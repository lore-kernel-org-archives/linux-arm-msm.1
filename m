Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112908;
	b=5Y7a4qCekBjZdrfYSYK39ZmzEOTxnol6qEQlDUrLzOtJEIs2/m2LxTceOjps7QsKBIID
	 9zPjfJoo+oESkti4X014AjUmrwv2gQ9prFFk3wc/siRxOcejlOeGbPP6UYAYGbunYPx57
	 Q89GluulDDJvR0dKlMLeuCWTx73oEn90F4wGD4gTjUG1q5GbUzgybSkKTjjQ2tDT8Bmem
	 GKmlbdlkJ5xePrLfRldHb3qzGmzc7DcjLA1ZT7na+MQZLixmj+Oedq/PX67cNJL9VCtfO
	 5nw0NmHgDrBVdfFAB9fNak3iHuBvB703CdnupzxMt2Dt/LKk90EOkvHVIOGDMhtCIpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
	b=vyjVlmMI2SL4K3GnUPigggx6ZhizIF8MONS0RI7ntdwXsW1xDW8XPDdSvuwXubQ4yPzR
	 AU5bl7VyEtVZEjmSrZlzZWuuJ3HVW48UD83xqPONx8ONVOvS2Y2urayVqLe/2fm6N77Av
	 24EiBUVj+W0WVcYUQ0P5QBRr8C0BE6Y9AVKY/kSEU21CIA/GRVPF5IjBnTyshvUgM9BFF
	 C++u4ZM6qGl0+Obdjcpb57oE5ITNQQdb4zh+za3NaFrki6svUCD/qnds2X27Rf0BbrWgJ
	 qlw9Xi1EJRtLhTVRR+ubgQ/Br2AiBuAqrwV1QO25TIf3On295TXG1yLww7y6nC+3fUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WktlQfAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCscQqik;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6A3A606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6A3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WktlQfAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SCscQqik
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOB5AgQ1026617
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9dnAbQfuklhQTy5hPFGNdi
	hrcWavhQVW0mlIP/jZdso=; b=WktlQfAug6NUaAG78wX3wMtzmA+eyepmklLMtl
	XXYsNp/f/3lHCewu5Ue3UJoQuMyrAoYS0nutTnVO6gUSaUJajVZZ6akDgxjQOEUq
	KVaoQ28PTlMe0aF8BmpZ4kQJTb+64dz7Fygu+v8buzvn11FjI75SrhZto0zTGsLT
	hxabOjyO9pixcZ9vcFKTcFO+DTFlZahE05nWrS+7BXmBBgrVhQAA4KeYO3N9HJEn
	6RfYCEiLUJb2ZXluKxo6YpakuFTvNe7qiNghL762mIRlFXGxianLVPoFFWWJRZ4j
	xHh0qie5f1EwlAMpVTkMdBZAwupCDIphpcd517kedgadhXKw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w83fs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:26 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so2886094eec.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112906; x=1798717706; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
        b=SCscQqikSkIZZ1BKgCChu4nZ5gGc9ed0y5AU07Q7Rg3RXvEJ4uAaKnblKIZU96Qrz/
         4hBj7GV/6zCeZ3Mv490j9aWWgL8RuF/1qdioY2g50nP1a4PsArAOGkZFM+9Gq922sHnC
         VKwK1YvPBKgUKTyHRkztQ9wdY/5PEh5T6rxemtxIK53A7zTZeSwtlSpwWpTPbTKTs8XH
         Gkj0DDFaKWfFXqp7pgTRu/n6c/TFyFmLB9Mterx/PZlfUYHjCnLtEAr37PBcGZak0b7N
         m2pmzo6XYwR/0Hf5OkKubE7UTER2PJFMCKASCzt2O3P2BQvOevqWRr/aoj1IJXumYFkS
         73nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112906; x=1798717706;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
        b=Mzcb4/qCVm5SZTwy2OaRoOlCaOjNlA4UUM3GCUjTAk76DYKc5TVv0Rg7iiQVJU8JOD
         32Pp16tVv0y4u05rcgmM+E0w3ta54lA9oy/AFldJjVBehU1qnHOjevfeU5P5iQRBF+JW
         vOExdlzOGptCIpDARQmv5p8olxDlFIjD3lhlLTr4h2mSfRwzNeCWrspZGnbo29UUbh9J
         bgf/+gV30dm+gCIJtMrRQFgnOpydL/6B6WlkUCIT5K2shcJ+szPeakJ0OoRflaldkP16
         WLZKndWp+MhDCZGkroJUlVGA2mTQFeOgd2Pn8IckKi+lqMYKf9VvAa8QoJmLG0l7h7dw
         hyHA==
X-Forwarded-Encrypted: i=1; AL+hErEkWRj+0DuzrQQHcKjFTTKd+Fs8W7fuxHtCRGOGAZKrYQ6cv3yU6TYB5ruA98Rcq1200+fCYrlojUJtm8cH@vger.kernel.org
X-Gm-Message-State: AB4q+uEEjWto2Ht7U5Zr8NAx4pctmtqtsubBYO5gpsZWqgeP5lXSO/4s
	l5IUMwJkhzELXTVYSAzPJIunuIP+p1Iqvt0nXLUTz+ivqeo2/F88944xPACgY+BZnj3DzjvHOBe
	RzCPj+ZsxdVcCw2/hk80R/VpldZagAtD6RlVGXhgYLTNrEh+hC2q2Mw3QHZys8ixGRKYt
X-Gm-Gg: AZFdTZcA6GNfM9o+3Xi3Jm3pU8mlBZ59R9Za8QMPX4D32c0r9L7GKpa1av1uytvhFL1
	lvUctUifWCepZWLLam621uFuu/8pb5qV6Rri/+355oB0nXOFjwxreLU4yW2jzTKAXs2ZSuclGA5
	TWkMr9A7vcF0PTIU6zNBWNI4vvpmJ195KJlIF2qZJ/ucjSvhc/bfQt8gvfChist/Dl5zC4cdJQ0
	LdT0i4X/MxYC38Aqzc3qa+1As74Mpywa8qFqJVMIv59wmkXUkpy7WkTUirEbivwNIQVy+B80RrV
	vqzw6z0nv5s2Vb24X/WjfOtc3tEN1xXqXpZxXZ3FiKLHhFCo3kK3LlwhFoupjVb5KwPYF9VOo6B
	ExFp3FkIHQGGZddYR9U8T8V4PLkPfURJQUT5Lc4gIMWHlRdz0Z+K/4Ym6jFgFDBldD/obqhjwzr
	cE0zZpqL/JzXbNvSvq5cc=
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr12733089eec.20.1798112905605;
        Thu, 24 Dec 2026 03:48:25 -0800 (PST)
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr12733033eec.20.1798112905052;
        Thu, 24 Dec 2026 03:48:25 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:24 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Subject: [PATCH v9 0/4] of_iommu: add support for "iommu-ranges"
Date: Thu, 24 Dec 2026 17:17:37 +0530
Message-Id: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFkGLWsC/33OSQ6CMBQG4KuYri3pAB1ceQ9jCHSQJkK1lUZDu
 LuFFQt00+R/w/c6gWiCMxGcDhMIJrno/JCDPB6A6prhZqDTOQOCCMMYUdhoXTvf92MdlnaEVSm
 VpbZFgnGQ1x7BWPdeycs1587Flw+f9UJiS/UPlhhEkDJsqSS4wZSefYzFc2zuKo8V+QGLmfjWY
 TsOz06lkOUECWoq8sMRG4egHUdkR0tUCiY5bfnef+Z5/gJL1NrYRwEAAA==
X-Change-ID: 20261103-add_iommu_ranges-549cf3fb0867
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112894; l=3869;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=Vmccxr/JU99a4g23lIqcCJ85a0+fabiuO5x0C02eQ1s=;
 b=cj0oI2wqj/zeuVNky/OwUCSuDhNpV+bE/9MsN8C1CEbUnDawEsuvWtaPd0AbESoEBU8uQzWSW
 BhVMsF1TmIfCTQD+wzWvmIFHLFxtnfMsYSFsFIvwn8SzPfJz5epmACY
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-ORIG-GUID: tXqbS74xBP674d8bbfboMCog85sSZGcq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX3wYw6Sst2YZe
 rDEo+zYdfTq1T+gnb2u8jUhI/px8n+wANV0pAT/XNFQ/wPUyRBvnBfeMzEdtVTSHpvohg8yEC/B
 wqK3RoYfVeeCUIr/0zPeRaAGaCpUH5o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX8v/b6hVAV26m
 JYcS0NmOW3cSXjL5KpwTKYFTClCO3wRq4Q3Fscr92AfHgiYVgUEPhrfn2j8z5zikASkpLeoq5EP
 SWWGMdD5rtw61NPcYKvE53l99nMjOjAjx7fiDuRzneRoRe3f9EAXsjEqEDCY4/EL3eay3jMGSYs
 ZA1GeP0V98DxZ0naZfMTsy/rryGD0Lf+ao2GxS1GD7eU5XbUasJuzo7FGN0P/ROLnBwXoyLf8Ar
 u85LuJD5JJHHy84RA0rCdT2IE0gjVwEWv7s17yNFAcJiKVVxXY4K/jSiIXi/Rll7D3YS+jQ0e0i
 qwaYblumzxUM5gGl23g/+sr0J/9s9FxDPW1ix8ytUptg1SmEepktUv+Apg475kEJ+Bf4IPWsDut
 j9LCkGqevVnxKoLPTw8tlHRjq0/HTo5+JY5659SQl1hHPsrvdqL4nJ2oUd49zZLaDFghnTA053m
 9niq3JIgO8lSxJFT4nQ==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2d068a cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=18qFwLbqBIf2JpEd1ngA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: tXqbS74xBP674d8bbfboMCog85sSZGcq
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

The series adds support for recently introduced property 
"iommu-ranges". It adds the required checks to error out for cases 
which are not following the schema definition.

Iommu-ranges was defined in schema with this PR
https://github.com/devicetree-org/dt-schema/pull/207

These changes are required for following clients
DCP display controller
https://lore.kernel.org/all/20261026-jshekhar-dcp-hlos-v2-0-7cf014efdee1@oss.qualcomm.com

fastrpc
https://lore.kernel.org/all/20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com

Iris video
https://lore.kernel.org/all/20261103-vpu_iommu_iova_handling-v6-0-e4b6ad864f8f@oss.qualcomm.com

This patch series is being posted as revision v6 onwards, since the 
patches were initially part of the media series [1]. The patches were
moved out to get review comments from iommu reviewers, which was 
otherwise looking as a media series. Happy to move this back to media 
series if anyone have any concerns. 
[1] 
https://lore.kernel.org/linux-media/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com

Dear IOMMU maintainers,

If there are no review comments, could you kindly apply the patches to a 
tree and share an immutable tag. Other media patches can proceed with 
that tag. Otherwise, if you prefer to have any other approach, kindly 
suggest.

Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
Changes in v9:
- Addressed handling of PROT (Will)
- Dropped iova_pfn() usage for handling pfn for IOVAs (Will)
  https://lore.kernel.org/all/20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com/
- Rebased on linux-next TOT.
- Link to v8: https://lore.kernel.org/r/20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com

Changes in v8:
- Drop patch#4 to avoid ABI break (Krzysztof)
- Update commit description for #3 (Dmitry)
- Link to v7: https://lore.kernel.org/r/20261106-add_iommu_ranges-v7-0-5c0f72083e52@oss.qualcomm.com

Changes in v7:
- Move the "iommu-addresses" behaviour change ("reg" required, non-direct
  mappings rejected) into its own patch before the iommu-ranges patch (Bryan)
- Make OF_IOMMU depend on OF_ADDRESS and drop the #if guards (Rob)
- Use resource_size_t for the size in vfio_find_dma() (Sashiko)
- End the derived trailing reserved region at PHYS_ADDR_MAX - 1 to avoid
  overflow (Sashiko)
- Add a dma-iommu fix to protect the IOVA rbtree anchor on 32-bit with
  64-bit dma_addr_t (Sashiko)
- Use the "iommu/of:" prefix and fix the subject case
- Link to v6: https://lore.kernel.org/r/20261103-add_iommu_ranges-v6-0-361f3921a133@oss.qualcomm.com

Changes in v6:
- Addressed sashiko comments.
- Addressed comment from Bryan.
- Link to v5: https://lore.kernel.org/all/20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com/

---
Vikash Garodia (4):
      iommu/dma: Keep reserved regions below the IOVA rbtree anchor
      iommu: Use resource_size_t for reserved region length
      iommu/of: Make OF_IOMMU depend on OF_ADDRESS
      iommu/of: Add support for "iommu-ranges" on a device node

 drivers/iommu/Kconfig           |   2 +-
 drivers/iommu/amd/iommu.c       |   2 +-
 drivers/iommu/dma-iommu.c       |  29 +++++++----
 drivers/iommu/intel/iommu.c     |   2 +-
 drivers/iommu/iommu.c           |   2 +-
 drivers/iommu/of_iommu.c        | 112 ++++++++++++++++++++++++++++++++++++++--
 drivers/iommu/virtio-iommu.c    |   2 +-
 drivers/of/address.c            |   2 +-
 drivers/vfio/vfio_iommu_type1.c |   2 +-
 include/linux/iommu.h           |   4 +-
 include/linux/of_address.h      |   2 +-
 11 files changed, 136 insertions(+), 25 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261103-add_iommu_ranges-549cf3fb0867

Best regards,
-- 
Vikash Garodia <vikash.garodia@oss.qualcomm.com>

