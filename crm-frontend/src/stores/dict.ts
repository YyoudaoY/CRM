import { defineStore } from 'pinia'
import { ref } from 'vue'
import type { DictItem } from '@/types/common'

export const useDictStore = defineStore('dict', () => {
  const dictData = ref<Map<string, DictItem[]>>(new Map())

  function setDictData(type: string, data: DictItem[]) {
    dictData.value.set(type, data)
  }

  function getDictData(type: string): DictItem[] {
    return dictData.value.get(type) || []
  }

  function getDictLabel(type: string, value: string): string {
    const items = getDictData(type)
    const item = items.find(item => item.dictValue === value)
    return item?.dictLabel || value
  }

  function clearDictData() {
    dictData.value.clear()
  }

  return {
    dictData,
    setDictData,
    getDictData,
    getDictLabel,
    clearDictData
  }
})
