Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155096;
	b=VZZRqQ5AOAz/LpyQyBo7dS4bR6sm4Q3uAtuHEzZB5oH+tuGM+DovkB9GZJv0zdoQ0vor
	 Yi4/DxsS4DpVtJL7YEniGNJyoEeyFdf4wTRqPS+B9j8PlFZr7Mz21dCMNZiq1RBhRK79z
	 z/L3/Hu3oRu4uN5k+FSuwLTDNmYP6Ku/OW4AHIjReOhElgQzmpT9y+1SO6NeRYrfUUf+T
	 5EiI1yo6o+GSVjmtpg43oaYQskzC0aL9Lwn8jY6B+WeZeAREbqHulWtJDH4haCxTFjkaG
	 y9KyJPJVEXxjJIhcPIp+dA/S0J1wgF5KxXEDvoisiwB+tBl5X/ZRlJ1+W1kYTSGjKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=;
	b=kCVepUCfwLqkSzJXh2VS/dkptGv0F8o0dYcIF6J1b75mXJt861YDdFqoIA76u50oCeez
	 U5zvTpU6OQ/WvtX14dm0+ZchuOsuB/TANO36x+eeD5aOmv7BhbdHZhdG58shSBUilz0ox
	 eTIF26HLZ0JMjrUvnAvN0n2lS+JXeaArOZnkCo58Q2jJksj8jyPJRc7wMDpqBSC9BhIt3
	 Hyxssl6L11wtH2byXf27NvGTx118IaQrJQnFkAArww8BcwH6ZtOCVs50vkSRO54e6c+KP
	 ukdNAqK0OyyI95rs4TLBj42mWzbKUOyXiPVpqJCoRDfqyq+1f8jSsNF4T1F2+H0qjwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nDzZJaYY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuU4WuM5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B454606A321
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B454606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nDzZJaYY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GuU4WuM5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlRQA1535133
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=; b=nDzZJaYYFCW0b9Nw
	pDlWnPA6idnLvmKDtj5tj+rGztO98Qyq0vAQdyJ7RLMqwDc1ANvBonYpx15tN30z
	ey8NKFTO1RwIIiUPJZDLTAHhbG0Upbdy+9E6rIEtNzcf4HxxFMfXcxXW36kl+1b4
	k+oSggedpAau6nUOZgOrJt17DbQYnEDmgWY/2EHaenpH2eqb2tWV2NH2JexiN4li
	oD4zQHbEfE1/HHX+e2J7m+bxzVxcSipNsJS2IDOnl2lVGEQCPT1FNzeU9A5Kkyly
	l5OkL5y8zKi8Gr2xC3mD8EneUdihcOtvqrg1WX0q66KVPF1ORFaR6Bi0CWKm7JQ3
	BFDIEA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00ck9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:34 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so446737385a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155094; x=1798759894; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=;
        b=GuU4WuM50UQ8Z+HKTdiFjA2ysawAsOcBWswLB7OdPEGcBXAJPlB9WD6/Sm6axZ/K6h
         u95F20m8YZj4rS37I4X1YQtKoFoyO1R8NXfbyVA6DYj7QqQ+YxXAl/jY4yVIc46ydtcP
         HsWp7Xo6Ne4wuq/fKvgTOrOum+85M+kj/+UuQAbu0rQIuNVw9bLs3FkMrrx65Lsi+Yfz
         i0qbSUinBjAv72Dg3LCtr1R1LReQYkW/PORx0mRaiy8yF9BNKv1TynlfykjynbqLbt1x
         F7xzABXXvDALIQKZ0P8IMztyU1kx1I3ABY7n6x9Wrw2MVqhozpe8JE7Kl0UvOxoNdbAR
         tRNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155094; x=1798759894;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UisBZX8u6X7+hMutZqFx+bT3a3NdbZo4UFX4iPsLfXw=;
        b=l+10O4WIDDOkVTumPLXdBotWX4WI8RDriYU7F8i5b5s04ax1nZswSihM1Vl1K+4kqD
         yX1QKJJ4ADLngrj3K6NZ1CKFQe6z6pa9CTEH+fchelM2pw8bV3kvsvDkNZUsVnev9ndF
         N3bCDl8QknBW5l7QImSEJZxXUI9gDqaXYyTtzuDonQ/HsK4PcirY3NOZD9p7PncKRqrY
         4jYvSvBGx7h2j8bTL+WSyRgGQsN8QaY4+vKvaFVG6ku+GT9SPUN0w0DspIuJUKTEKw+Z
         a14IGtQY78MuOkLX+BOKAKRCZ4KRnl9FvvK9d3T+AiHSEvBdOTsLiYAa9+vw4fGBrL8C
         kFhQ==
X-Forwarded-Encrypted: i=1; AL+hErFEh4roe++wWlwWtx1rLlw6CFKYsc7JBBq+Z36DBbdIFVE0wp/gYrELEOaIeIWfa058F4xcvQu9oIkQKns6@vger.kernel.org
X-Gm-Message-State: AB4q+uFOAv4PojHdW0arvDzjsgrNbPQhd4sprhfrbMIf7NxkR0u0Elv9
	p8ynB1qpSJEZnfGwfNl7kKeUkVf1POTkVJ7fD8OuiMpxl8eneZ2ymS0KZYJfvHmR+JuIRu20ycW
	Vrx25kCSx9ZDlwHMVzWOEeE1lvkOih6ydNEhUV4NIvVvKHMCM6bHVd5/4/hDZby5BXgAa
X-Gm-Gg: AZFdTZeytPPOIsG864uYuQ/Gx7TDNrHUILD30hXZrocoB7kY55HAV55DJvF4HxjbIfV
	126Kt13Y2DSq7eXBm0bftp90aydTPKXAtftX2grKRRuhDTckjVvDUNZ1JbRYp9VuzplrBpbewhv
	xDXjJVLDl8wZAZTTxqhQGhAWTdfLJigX4f5jacDN7GdawmyCmI1eGSt8MnjySAAV5xlZ/aHm/gD
	enRcH665T9G7uxwpi0j09p+adHcjGDtxi5qQA4VLIh8uIVYS/VrOS1klh0cA75Qk0a7mmfJIGy1
	XPzuUVZ90xE8jLFpBWL7DO5j948zUPCIx3cD/j0dGfi9ZH4JcmpluCQGWa/a4IYQ5ZV/ZvVDkPQ
	eb7RScMavWi0caSf40AoiulYFwELqPmR7gSH4D34UwoidKsAnuGS9yhfHbqpKUCfkeFaCpVOPQJ
	gNp7OaNUF9XH4GjoVYTFaB8RiuHiIIPJSCRRBrdBImPYasRlJ7EFSryWg8VbvOWvzRs4hgljBQ
X-Received: by 2002:a05:620a:f03:b0:955:e447:d277 with SMTP id af79cd13be357-9562e8b3c3emr1984910985a.71.1798155094193;
        Thu, 24 Dec 2026 15:31:34 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:955:e447:d277 with SMTP id af79cd13be357-9562e8b3c3emr1984904485a.71.1798155093544;
        Thu, 24 Dec 2026 15:31:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:05 +0200
Subject: [PATCH v3 2/6] iommu/msm: track a context master per device and
 IOMMU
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
Message-Id: <20261225-fix-qcom-smmu-v3-2-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6057;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=Kbn93bRKOPuGrhRPOOj12pIjsMyuMeltjsYs6Zbfmz0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatBCU6d+2wAFAh4YSXu5TSdHrtDi9oSLHIyi
 lEjgKjG3TSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rQQAKCRCLPIo+Aiko
 1aN/B/49wl5L7nCRTV21YKH0P9Bqj+/KKyxvpoAwxl6RtXfXmoxkIpQ71L6oD/kAN/tnRsckTyt
 YPK6Xis7EynkKDY1flJ9Y3M59ce+vepY7V0gacwDqe58G2sb6401Jy8WkY89Otbd3wZ/wkNiPLq
 ulpQTrzscrNr6u8WXYdkMvhHtb7R9fs5Amdkbim2kcJwmwlU4i5Sabso++oOOOXxvdF6YjaoF1z
 kJYIYo4t2VN8At+OxcKWsbaHHlBdeCUc5gX57hkiYCy7Rka8hPxwT3JUeyaLWLrHAJyIpDtvN/P
 0lp6UbXOSpyw/0QAMLH1eVPqEBLlEDycG7MYgJJjeV9VHEoZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX7FgaYD5djV6k
 1TAeQ8dQWq11gKfghmgltkkjwduOrx+BNOsBbHNtcI2kuU17PcUGSff7B8Cwa8EFIyoe8iJ/i5A
 9o6NUEuUauxCiQYGXSscSmQx6avZioBnTy86Ncla8GDPQ/LmooyWMvU/ivvZHUF19G2yVxicyiy
 DTiXEdOwJxxJHlHAHWtWj9rxpTSBZew9h/c2cNLerCPgGY/xhrDM8BsWsee0clsNLeQ/AtAfs6W
 MSSRJeM9yKBsGq+3vSwSrnUp7mDoTma+JMZKpn6O5WqklV1NuUD8k1oebbHmlPK1kVk/tioEAkq
 GBdvFfKwtpVrd8BFFOZ0hmksGnRgPJJsFKHxsiV9GATVQk6nv2apmYrWFLZsbqWZZYlOHadY2f/
 Hd95L+DIXJaigxadqX46YTw/yyuMcj2B1dESKptGQzx6IaogVVzOQKBUUL3XNRM7Aun8sf9ovrU
 UnzErkuqpvtd49YcajQ==
X-Proofpoint-GUID: khb4y64gnyNh7G9OhR8_qAtI_edpZsaP
X-Proofpoint-ORIG-GUID: khb4y64gnyNh7G9OhR8_qAtI_edpZsaP
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2dab56 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=NB2GtN1_7RWpjchEhWAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXyC1boqPWxfqF
 hJpsoNFdcsIcCYBO7hNW4s06XYeFndIlRxHGyVvlzUBb0R7pLBdYnoFZzsDMSOSPEdzJqZ/DqJW
 13O7g6fUs3F7v6nFgZROoRv3vIW5gUY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

insert_iommu_master() decided whether to allocate a struct
msm_iommu_ctx_dev by testing whether the IOMMU's ctx_list was empty,
caching the result in dev_iommu_priv, then unconditionally dereferenced
the master:

	master = dev_iommu_priv_get(dev);
	if (list_empty(&(*iommu)->ctx_list)) {
		master = kzalloc_obj(...);
		...
	}
	for (sid = 0; sid < master->num_mids; sid++)

Neither key is right. A master describes one device on one IOMMU
instance: the attach and lookup paths find a device on an IOMMU by
walking that IOMMU's ctx_list for a master whose of_node matches. The
ctx_list emptiness test is per-IOMMU, and the dev_iommu_priv cache is
per-device, so the two disagree as soon as one device spans several
IOMMUs. On apq8064 the GPU uses &gfx3d and &gfx3d1 and the display
controller uses &mdp_port0 and &mdp_port1, each instance carrying the
same stream IDs.

The per-device cache also turns into a NULL dereference. When the first
of a device's IOMMUs registers, iommu_device_register() walks the bus and
drives ->of_xlate(), which links a master onto that IOMMU's ctx_list. The
device cannot finish probing because its second IOMMU is not registered
yet (-EPROBE_DEFER); that tears down dev->iommu and drops the cached
master, but the master stays linked on the first IOMMU's ctx_list. Once
the second IOMMU registers, its bus walk replays of_iommu_configure() for
all of the device's entries, so ->of_xlate() runs again for the first
IOMMU: dev_iommu_priv is NULL while ctx_list is not empty, allocation is
skipped and master->num_mids dereferences NULL:

  qcom_iommu_of_xlate from of_iommu_xlate
  of_iommu_xlate from of_iommu_configure
  of_iommu_configure from platform_dma_configure
  platform_dma_configure from __iommu_probe_device
  __iommu_probe_device from probe_iommu_group
  probe_iommu_group from bus_for_each_dev
  bus_for_each_dev from iommu_device_register
  iommu_device_register from msm_iommu_probe

The faulty guard has been there since the driver gained generic master
bindings, but it stayed dormant for years because a device's ->of_xlate()
only ran once all of its IOMMUs were present. It became reachable when
iommu_fwspec_init() started deferring per instance on the ->ready flag,
which is what lets a master be stranded on the first IOMMU and then have
->of_xlate() replayed with dev_iommu_priv already reset. Hence the two
Fixes below: the first introduced the guard, the second made it fatal.

Look the master up in the target IOMMU's ctx_list instead, allocating one
only when that IOMMU has none for the device yet. Each instance now keeps
its own master and gets programmed with the full set of stream IDs.

That replay also means a master outlives the attempt that built it, so
the stream IDs it already holds have to be dropped before the next
attempt collects them again, or every ID is seen twice and the whole set
is reported as repeated. dev_iommu_priv is now free, and it is allocated
and cleared together with dev->iommu, so use it to recognise the first
->of_xlate() of an attempt and reset the device's masters there.

Fixes: f78ebca8ff3d ("iommu/msm: Add support for generic master bindings")
Fixes: da33e87bd2bf ("iommu: Handle yet another race around registration")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 49 +++++++++++++++++++++++++++++++++++++----------
 1 file changed, 39 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 3c5e3e4f738d..70355384616d 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -603,24 +603,51 @@ static void print_ctx_regs(void __iomem *base, int ctx)
 	       GET_SCTLR(base, ctx), GET_ACTLR(base, ctx));
 }
 
+/*
+ * ->of_xlate() is replayed from scratch every time the client device's probe
+ * is retried, so the stream IDs gathered by the previous attempt have to be
+ * dropped before the new set is collected. dev_iommu_priv lives in dev->iommu,
+ * which the IOMMU core frees whenever an attempt fails, so a NULL value marks
+ * the first ->of_xlate() call of a pass. The device itself is stored as the
+ * marker, its value is never used.
+ */
+static void start_of_xlate_pass(struct device *dev)
+{
+	struct msm_iommu_dev *iommu;
+	struct msm_iommu_ctx_dev *master;
+
+	if (dev_iommu_priv_get(dev))
+		return;
+
+	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
+		list_for_each_entry(master, &iommu->ctx_list, list)
+			if (master->of_node == dev->of_node)
+				master->num_mids = 0;
+
+	dev_iommu_priv_set(dev, dev);
+}
+
 static int insert_iommu_master(struct device *dev,
 				struct msm_iommu_dev **iommu,
 				const struct of_phandle_args *spec)
 {
-	struct msm_iommu_ctx_dev *master = dev_iommu_priv_get(dev);
+	struct msm_iommu_ctx_dev *master;
 	int sid;
 
-	if (list_empty(&(*iommu)->ctx_list)) {
-		master = kzalloc_obj(*master, GFP_ATOMIC);
-		if (!master) {
-			dev_err(dev, "Failed to allocate iommu_master\n");
-			return -ENOMEM;
-		}
-		master->of_node = dev->of_node;
-		list_add(&master->list, &(*iommu)->ctx_list);
-		dev_iommu_priv_set(dev, master);
+	/* A master describes one device on one IOMMU instance. */
+	list_for_each_entry(master, &(*iommu)->ctx_list, list)
+		if (master->of_node == dev->of_node)
+			goto add_sid;
+
+	master = kzalloc_obj(*master, GFP_ATOMIC);
+	if (!master) {
+		dev_err(dev, "Failed to allocate iommu_master\n");
+		return -ENOMEM;
 	}
+	master->of_node = dev->of_node;
+	list_add(&master->list, &(*iommu)->ctx_list);
 
+add_sid:
 	for (sid = 0; sid < master->num_mids; sid++)
 		if (master->mids[sid] == spec->args[0]) {
 			dev_warn(dev, "Stream ID 0x%x repeated; ignoring\n",
@@ -655,6 +682,8 @@ static int qcom_iommu_of_xlate(struct device *dev,
 		goto fail;
 	}
 
+	start_of_xlate_pass(dev);
+
 	ret = insert_iommu_master(dev, &iommu, spec);
 fail:
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);

-- 
2.47.3

