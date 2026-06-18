from fastapi import FastAPI, HTTPException
from enum import Enum


app = FastAPI()

class GenreURLChoices(Enum):
    BEAUTIFUL = 'beautiful'
    LAZY = 'lazy'
    SMART = 'smart'


BANDS = [
    {'id': 1, 'name': 'Ben', 'genre': 'Beautiful'},
    {'id': 2, 'name': 'Tom', 'genre': 'Lazy'},
    {'id': 3, 'name': 'Becky', 'genre': 'Smart'},
    {'id': 4, 'name': 'Heuk', 'genre': 'Lazy'},
]

@app.get("/bands")
async def bands()-> list[dict]:
    return BANDS

@app.get('/bands/{band_id}')
async def bands(band_id:int)-> dict:
    band = next((b for b in BANDS if b['id'] == band_id), None)
    if band is None:
        # status code 404
        raise HTTPException(status_code=404, detail= 'Bands not found' )
    return band 

@app.get('/bands/genre/{genre}')
async def bands_for_genre(genre: GenreURLChoices)-> list[dict]:
    return[
        b for b in BANDS if b['genre'].lower()== genre.value
    ]

