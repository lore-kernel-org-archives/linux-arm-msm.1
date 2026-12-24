Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112918;
	b=ZAoXSzGv7TPOm3kIWwDhbO+6n/+NotEHVCO0XQ6xs17W7lUdm4rzU8hFCgkiuchUotL/
	 vAGT9oiGc9xKDh4iR/S84EujaGRArSJiXU0u8ZDRog/0ldajvueVw6cGKmuF8tNGoAwK0
	 sHzsfqsxHHdymG8ZViux70CFGnOW1TSKTcrJW+9vuI7YhOsmlVR6UC88vIg+vPLSa79AM
	 ZhL1BWHFctjvhtEPpsUf5GrhvltorKAV0vw4U0szyeYiXGbydyoUSYDFa4rdqyGbk2ooE
	 u1BRbJDv3oowv9GSNAH/In7X04A2KM84JzM6+mAMPqfb7MJIUFbucYVFzjdWru2Qp5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
	b=3yFb6Sbtjh8hkFjtPd4JfE44TpNnrxwgBo3JKOpXjUL7JMLUP1f614C2QHnYIhx/pu4A
	 an0KUiXVAG35MDwoz9TpddPifeUD24nQGK/2cK5IvEi4Pwk6QTLUmVTTzAYyeWTaxGB03
	 RnOqJbBAlndMucPJgiOMUCbpCZjT7DzjI8u8G3kx70YPMNX01aE8MsddzPGqOQOgIPPcO
	 t4FRv3LxreEzP/oP8StHRrDAUFlg3Q0SFBX/KwqjyCClfLQvylctF2Nx9q+L6jcX++05c
	 BEfg4Q+aEnQf7dhT2bEnAj7uuiIYqjEBwAFPuoJze50oWf5QYMpBu+bxY9VYGUjLBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AurH5SM+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jGyMem7u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47872606A334
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47872606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AurH5SM+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jGyMem7u
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOB4UGB1024976
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=; b=AurH5SM+1lYf77sw
	gxJ6fgvlz3+alE2iKiXFNq2josRH88MVgH0ccuJLaMC2ilCR2MMlrv8SJSoCQZHa
	NjsrquwtfMSA0DrGQAce9aZqwpKhsMLZ7pjfrNtVUOEeRo+EtWiv09ycoWVeVNJv
	e+2EOuBHET6VQ0jReBuqkzEdWWWSo7JrmLP0ImLM6n/4eo0YKMwitKl3TjLqAZn8
	aAUUiMnd1NFPmWUYS+WrZvmWvIBQEBwR62ifPCPIco8l6NnYvMGHChL4sFbuXTvg
	YDRA8EGKcbLI4qyUBb63LjdZR+5WLwXpa3uq2DeXaoJbxn/bUuCAhHnkd+UiwHb+
	nFy4nA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w83gp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:48:36 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso3811021eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112916; x=1798717716; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
        b=jGyMem7uVllKDFCYvTtuEUiBMXcFGSh+MFqqLq+eoF3dn01ZtZSiW9g43AJrFjLCwE
         53zXUU230Ra7JXrERyROMZ5fNCZ+GwzMMrMyYzHyQ3jx8d51HkYPMsWTiiAPa1ubVcRJ
         p9zzfB/4/V3oVF9yS5T8ZASgo9kFyoubL/zA/+12WscXzBzl7lXr8dk8OeHyCrz5DDgT
         YvlP9taSMjRZWdbJssBn//rb34D5svJriws74vfJICQ/L9SImDA7xV/jy7N3eZMA2KPr
         7dZJog3seMNGJsSdnBK+w5H92Pkt27kkbfLkg8ff34ue+PPbscg9nyUvTZevAcN9I54L
         QOwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112916; x=1798717716;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gE5xPNYYb4ej9imdoTafpe3ngeFLum9EuejjcpyiAuo=;
        b=j5hR2wCG1QQ9B+HGHKxXtz35ObQN3wA515Og8e89qSm3oyQ5oLBtCg+qxAUZMA+KBI
         LzfnCYvB2dpZOudDCWVfiAq+SRvj2iiKgp/HCzCz92LNP590Gq0sPMiPOr7OKDovt1Mc
         qAEbx/sR6B+OXBS6HAHVtG+6OFbD/8NjdNBKVOiLiCh+T+GOpK0UQ/wM6Axrbr8feCbw
         7pvbNW1cEU0yzipuwzDq4mrtrWob8NMSBry28pYbGKx1ySWhtfvRJQj4frJDznklULkT
         dZr7r+hOu5ZyQ2CGBGDvyWTD6uieFzlXWsfPCM2ZSBdrTfzUktMN2VkNPOBiAY42kfns
         Hr8g==
X-Forwarded-Encrypted: i=1; AL+hErHUdd1XG+ibydFq9q3JrJdDAtyNs9SKU6knEUJfAEGlTr5HXxSP27vH3VcJY871KxV4MHxhGrG+N4NcHr2F@vger.kernel.org
X-Gm-Message-State: AB4q+uE1VnlyTWacNScLSRJKvkXm64YJSr1GthdNMTjKNc+FZBadEMaR
	tkNZgrPgjDw4Gy0el9IdrL2lkKI0EfQoHX4sNFix37pz0cGCVDVh7gc9ve+Aq9QiN6OOvQyMkEs
	lVkBHBSx+ZkOOzsK3KUaOdLNkR5XukRp4kmhnxDrKe8wTnJ3DLURX9HcPN1DVjXJWUpiP
X-Gm-Gg: AZFdTZcFTBSgzL78QtM6A2XCzkg4EtRXRlLQFrTxlmRT2utjsbOhJa/A8QveK+8ntRk
	VCD/FHtdYFcBKs2dbtggB+yJ3gnGhSBvog2Bqd40fI+NPCmJuW5pBFOBBoFk8F7RuxEoobTXdHS
	JNorV8aLGCIDYV8Aigv8pcgt4AOecBBtJAme98I7MtEKMREbGSu+Kd2XbvRZBfWgzxVnM/I72dn
	W6xTGtRrvDRGFB7Sy+/k3AY1RJ6y8At+7QNnrM/OwGB5gs+2bql+EXm8wWbzwSNXPD2OQVfWWYi
	cnLnDsKh3QF+a8GXqTu/4BV/dvDS6O+FyveMBsRyW8cD4LSHzGs50leyH3oiHN639ORYlPl+ZLk
	THS2XQUJPOe9dDjMVhnoYDiopYW8zX+lNA9EV9rA0mfz31z4srn/yZ7iH3i8a87vWRpF/SXVN48
	IpYCvszuLQZVg874vlWY8=
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr7761329eec.31.1798112915777;
        Thu, 24 Dec 2026 03:48:35 -0800 (PST)
X-Received: by 2002:a05:693c:a8c9:10b0:387:2e08:8085 with SMTP id 5a478bee46e88-38b27972180mr7761298eec.31.1798112915233;
        Thu, 24 Dec 2026 03:48:35 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:34 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 17:17:38 +0530
Subject: [PATCH v9 1/4] iommu/dma: Keep reserved regions below the IOVA
 rbtree anchor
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
Message-Id: <20261224-add_iommu_ranges-v9-1-9bf2b7ef71c7@oss.qualcomm.com>
References: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
In-Reply-To: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112895; l=4349;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=fPfIj4uAAYnEws+j9Uf20yZB2gU6UzDLWgITNvi9rgY=;
 b=t3uHYzggHulXBjWriGG7UezRfovyBnuFqykdKj8jHyK8ZbDit8AamnFx8iPpDWG931a6eJVE8
 bqmLdfupGWjANFCY8K0rS6LJSiH56ob+Wst7H3ANuRv9Ivw4KY+qrX3
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-ORIG-GUID: gw9Dr_S60bTh_BwpvYaTbAcXuRbXn4_P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfXxpqwIe0F/uUQ
 2jMbfUR4rHTg5PHHUK2rllC5l46qBaXugyptYrAL8Sg+GdpOKXSBe2xV/kTjxyZJbZPaYpvO7Nn
 z2cZF95niCCri4TL7HksXin7kirVkTs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX9ey80p7GvX7M
 qKdBmBjqTvFcmO3PnvOMiUdBS0Az3si6akrelhbE9BtOc1EKNkvE6jhcpG4dVV/vDLS2g1PIXo/
 oph0t/X/VGHXEH/DVEwKvipe8Xhzx59BGdR0s+ASHWo6aMVRnPyVzxnRKmAk+JGsa7bbiXuFYPO
 yPPSa7bon/oJWQTajCj67j1WM6p1bFE3f1dhYj8Qa90VdVJAqnsl3CSH5j31jgRpXERGODRr4PJ
 CTlHl51duXDSddKukejJHKOA/2Yxw8Mvm06Wo6G95k/ncbpAImwRroaLBCeFTC8hO8vYNG5uble
 yARWe1M106uP+fqzVMLlv8kOjpyT8zygwF+BMGyYT4ipIWvAD8j9ote8vtw0A2N0XU6EucUgTZI
 Va80BAgwPAL0dbNyoLkjtfenTSpzSyLpmPeQx9lhlQEhnfSU+SBsKjgP9JvDWCpwgH3468Ipzm/
 7G1xHOyrUcR1lyGGzRg==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2d0694 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=eIp4npGfK-wtcHCMcLwA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: gw9Dr_S60bTh_BwpvYaTbAcXuRbXn4_P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

The IOVA allocator tracks address ranges by page frame number (PFN).
The highest node in its rbtree is a fixed anchor at PFN ~0UL, which is
embedded in the DMA cookie. dma-iommu converts reserved regions to PFNs
with iova_pfn(), which returns unsigned long. On x86-32 with PAE,
addresses are 64-bit but unsigned long is 32-bit, so the upper bits of
the PFN are lost.
A reserved region that ends at the top of the address space then gets
the anchor's PFN. reserve_iova() merges it into the anchor and lowers
the anchor's pfn_lo. At teardown, free_iova_mem() no longer recognises
the anchor and frees it to iova_cache, which corrupts the slab. PCI host
bridge windows above 16TiB and the reservation after the last PCI DMA
window hit the same problem.
Compute the PFNs in u64. Skip ranges that start above the PFN space and
clamp the end one PFN below the anchor. The allocator never hands out
those IOVAs, so nothing is lost. On 64-bit, PFNs never reach ~0UL, so
nothing changes there.

Fixes: fade1ec055dc ("iommu/dma: Avoid PCI host bridge windows")
Fixes: 7c1b058c8b5a ("iommu/dma: Handle IOMMU API reserved regions")
Fixes: aadad097cd46 ("iommu/dma: Reserve IOVA for PCIe inaccessible DMA address")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-195658@kernel.org/
Cc: stable@vger.kernel.org
Reviewed-by: Krzysztof Kozlowski <krzk@kernel.org>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Co-developed-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
 drivers/iommu/dma-iommu.c | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 4af53712023623b21c0bff359b18a74c42db6082..3a1c46110a252db1154201ae1c18d773d17b9a28 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -505,12 +505,27 @@ static int iommu_dma_ranges_sort(void *priv, const struct list_head *a,
 	return res_a->res->start > res_b->res->start;
 }
 
+/*
+ * IOVA PFNs are unsigned long, and ~0UL is the rbtree anchor. On 32-bit
+ * with a 64-bit dma_addr_t, iova_pfn() would truncate the range. Compute
+ * the PFNs in u64 instead, skip a range that starts beyond the PFN space
+ * and clamp its end below the anchor. Such IOVAs cannot be allocated.
+ */
+static void iova_reserve_range(struct iova_domain *iovad, u64 start, u64 end)
+{
+	u64 lo = start >> iova_shift(iovad);
+	u64 hi = end >> iova_shift(iovad);
+
+	if (lo < ULONG_MAX)
+		reserve_iova(iovad, lo, min(hi, ULONG_MAX - 1));
+}
+
 static int iova_reserve_pci_window_fn(phys_addr_t start, phys_addr_t end,
 				      void *data)
 {
 	struct iova_domain *iovad = data;
 
-	reserve_iova(iovad, iova_pfn(iovad, start), iova_pfn(iovad, end));
+	iova_reserve_range(iovad, start, end);
 	return 0;
 }
 
@@ -519,7 +534,6 @@ static int iova_reserve_pci_windows(struct pci_dev *dev,
 {
 	struct pci_host_bridge *bridge = pci_find_host_bridge(dev->bus);
 	struct resource_entry *window;
-	unsigned long lo, hi;
 	phys_addr_t start = 0, end;
 	int ret;
 
@@ -534,9 +548,7 @@ static int iova_reserve_pci_windows(struct pci_dev *dev,
 		end = window->res->start - window->offset;
 resv_iova:
 		if (end > start) {
-			lo = iova_pfn(iovad, start);
-			hi = iova_pfn(iovad, end);
-			reserve_iova(iovad, lo, hi);
+			iova_reserve_range(iovad, start, end);
 		} else if (end < start) {
 			/* DMA ranges should be non-overlapping */
 			dev_err(&dev->dev,
@@ -574,15 +586,12 @@ static int iova_reserve_iommu_regions(struct device *dev,
 
 	iommu_get_resv_regions(dev, &resv_regions);
 	list_for_each_entry(region, &resv_regions, list) {
-		unsigned long lo, hi;
-
 		/* We ARE the software that manages these! */
 		if (region->type == IOMMU_RESV_SW_MSI)
 			continue;
 
-		lo = iova_pfn(iovad, region->start);
-		hi = iova_pfn(iovad, region->start + region->length - 1);
-		reserve_iova(iovad, lo, hi);
+		iova_reserve_range(iovad, region->start,
+				   region->start + region->length - 1);
 
 		if (region->type == IOMMU_RESV_MSI)
 			ret = cookie_init_hw_msi_region(cookie, region->start,

-- 
2.34.1

