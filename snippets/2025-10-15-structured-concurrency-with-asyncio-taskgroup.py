# Structured concurrency with asyncio.TaskGroup (2025-10-15)

import asyncio

async def fetch(client, url):
    async with asyncio.timeout(5):
        return await client.get(url)

async def main(urls):
    results = []
    async with asyncio.TaskGroup() as tg:
        tasks = [tg.create_task(fetch(client, u)) for u in urls]
    return [t.result() for t in tasks]
