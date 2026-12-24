Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155103;
	b=VdxidevTItG9D8JGjLeCB3cCoXqjToADKC7NNpTT5E1Jdztp5Qb8LVmIUXRF3YUoKWhw
	 im9BhmuXc/Wiy8JfPSfKGHUTvESqTSGIgYV9vIRAQOJ38IbPYjeTi9KkypswpBleqBgc9
	 nFiWfAStVvKJnko+6MBTv33HN8d2eF51YdHLJxpwId8YT9Ehh2/yc94zAVdWS6MrNWtot
	 GiAiZrSz0tpIbG3QSJlt3QCdVRz+UkfzJilpa5VhXQt8VrPmaBUYBHtBPAFEhBZA1E2o9
	 TSltRpDNrdINH1ONeg8GZNJa6X1Ht0uiKKcOdPqI1legxUaERpyOQsv0oMuSdlt94jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
	b=1YCqqG36neJYIUgsIhgvPUlASZbzzfxhUAb2K/HcvyEHXc6HTGeLF7TgadldIHSWVSDh
	 u+3G/e5nY8Rj0/LPLM1AfPosV0SDEyZaXrlGVHgSnC1MRt3DQQkpXlENNJ7CBB2jzr5cU
	 uOAFwD50A1EuqO/H/fVsE9Ag5pxgIwwrm8pj6yo49HFa/B9d+mlOwhI9AZJzE3gMRVfKE
	 /VY4lZYggXqv7vRzCNGRdaIYN4oLK5wMUKns4nemb6CLBPK9k+aNG3OynvI5MGZavBJzC
	 yn7o/R5D6Cvu0sDo0spr2c/NxVIZ1LIoCIPkHNMW12IcEczMD+Czmd0IFe8F7tH219g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IkCwig/N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RyzkGKfm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BE8606A326
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BE8606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkCwig/N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RyzkGKfm
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlQVh1534933
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=; b=IkCwig/N/IkkYWvF
	DLAXl/nHTc1KAtjYKOdDoH+z3aXNxokqS6nV9bAXpEk4xCca44YnQK2jwFi3wVY7
	PfMXBTmogoE/9dF5m63Rje4y50QvbnLPfLLUhJgNJeA9IFj5C/V8GHmNpn1J8R9f
	61QjtPxO+u3ZJXFtZ3KQFC6k3hf6DWgW9hwpfNWJMoV8T0oY5xoyaZgYQgbLd6en
	m8KxVYy60yHYPC7myUe85oSGLpHmKFXmFoCWRz+V7P5n1XV6TLH4dYHDHJT06WAn
	MUgPn4i+k4FmSSJdBBsFoXWP26++T7c5kuBU6TqL0rqikxLW5JcaNorxPlho1HVp
	0koJog==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g00cm1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 23:31:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95370f75e01so446747185a.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 15:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155101; x=1798759901; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=RyzkGKfmG1yXoaPMSkJ7KL+m5Y1PZV0uYfMxWwUqm4kHELTQu+dRF0zoW3Qdr06kOv
         jMYvwncgBmYmhn8N3ehV0wjVMPLfQQE2COlDfCQK/2cG3huBLafn5m56tImwnCt7xpuV
         28BAvGua74d6tGBrI+9JBFt70lnEpCXpvslisRXTW0QceXVSlAfQ2OCc6/xVkGlu9YbA
         YAL4OmsFV8r65+K9O2flq6vlLT7YJbuESWZT89lanlPra89fi2p1sv5T87w2B+iQnKfT
         9zRUMXVcxSLeahmL/fWqI33Ovj7d1u3wxxhmmWjgpyV+0Ska6m5JFN0b2ZAEH1z1V5ZB
         Ia1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155101; x=1798759901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=1dgM75hmJIEPZiTcGBkcFIK/wTPJKTyT2kR7ZA6vwOyIDtpyainXYZR78AaUm4Aacx
         zGQgjj7kGjHpouK4tjlXheVs6BjQh0uPEeh+0h43jXe5YmMlzMUhmXWX4v+a1qq3+tlo
         T7/Q+pzKcHM8qxRn4NQcPp5B2quezbfGNGKigKO4pILr9gx+xs8U9IqNJEyJztOicEZT
         pgAZhyP+0eyl5I2j80TlXcL7LOWsslcQut86B8O4PfI3cK2eha9xAE5Ebx+NfJG5SU8a
         Wk6wnh4sSiXvQGxBeB2d+2tSLNOFTd3duXqVUylhu67R27msKcwAteNG0NxXyeuikitP
         3mWQ==
X-Forwarded-Encrypted: i=1; AL+hErFTs472Uzos8N3oO7bMFadcQarumRlXi2eIVUB/gWdUPUKoPkWl+6jdQkWWGD4R8HLdD+5zUhwS8NGrSfTE@vger.kernel.org
X-Gm-Message-State: AB4q+uH+YIZadWOw/RCkIeziOUGKOUIgpZFvYKYXfVsF46nzy+8Hdv4E
	9swUXrkQ+2xahPM2BXdvZD2/ARzQzxHRESpDJseiA/0Lb5QE/ox8hHrYUDWuRJO/P6yy9aAGgUC
	alv5tJtzBoUVkVvoUL8A48GLx6PQr8Cfi29oKbeuNd4JtSBULcSloljqlTwCYmZI9Idwr
X-Gm-Gg: AZFdTZesUSEOyTmGorN+vf09e+7kJQSi/dRoRgLLKdMfBemrqrVstEb1GGwoU4+GUpd
	XoeBd5r8oDnYrNPZmtsI5hX+KNh7XoPYQaWzjlbG/6KTOyopw6R1pEbz2glNUt7TwxFagliuepB
	8vxT4f378uLgMo6RQdxJv2FXv2ev0jQaL30KLt6t4Q+jDhYFiJvjqtXvqrSeRg23CFVkgFTRsZ1
	6Gx8regaVheXz9XeO75YnpNxvuxc1JQpqmJUzhJUb42+W54TPHx40caqWLxVO8LgL4wZ2yt87g2
	rFUmZ7trfuGlnnTQvG1y6InxXbKpSW2mqM03k4CPHrlWk2OBkTZwlDyyMYnhAiAYLTw+vo9aWFG
	e0dTLGOBjXDimIF7ucyjsaGseQlm/erRiV4CHTnUxYBj7ovi1c+OhzbM9ZHkA7aJXwCZSmo/Q1A
	VXv/S9Pot21Abo1KY3xYMh8oG/w2zN2i9RPV563CNrpHSWd7WHqf0TDu/HIc6gj2+0xcboeZZN
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018654085a.5.1798155100848;
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018649185a.5.1798155100345;
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:07 +0200
Subject: [PATCH v3 4/6] iommu/msm: tie the page table lifetime to the
 domain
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
Message-Id: <20261225-fix-qcom-smmu-v3-4-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2973;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ihF2plhr26lkSAQ+EhNSu6kELoeSrk8sidzjN3eFg20=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatEsT4hXiwatEgCpq5GIrItVEtErBoEbjThf
 S5zc3qTt2OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRAAKCRCLPIo+Aiko
 1UcjB/4gV28TicSIu09sqm7dHJVEy3bN7+wkic7M7DhTMxLrfSQd81zCIkCNmNC1iPT698MzGHg
 jrG4zuvCLHcqDEKFeTmM0SZ64Pfyk24ZQ8iTaWlAKWi1GQJSG0Nu4LF8Zs5HdcOyGMAwNToqfXx
 Jy4LOXnbwahMHgG1XdNk2le73lXZ1ZNC/cdI+mELbM30gt3gclb+TnYkgSsr+itU/2/3X8ySBZF
 8DtXI5mU21BoTCY7zEL3DSUrPZ8M78KBwH5j+5mL0dJ7ktS04QbeW8dnMx6lirLENnTZWPwhaO8
 bpIkJMDE5L11y+7CI6IdVGrcviKgowjc5NK2W0+cBEeewajN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXxnMw3j9Y4UPv
 J+IsUIAf95Y2MEJslNnQdkJt6Sa/u9irsiE8mHuQbdpbzPc2V4PJiLD3ZEIhRMwqXzYyPcj/v+X
 eKOWa48bshRdOx+h+CqvUbPDP5nj+P8+aufhCv4bapoFAkF7tSNaxg2GiS9pUBmSJj8vqn3B4f7
 DYKEeJa+87PhMbC1oran5g3pbFlJvsVVaSMTDD28Fy4fIxvgueCdnQ/eq872H7WuIxIong1WdM+
 enjt+nDYaorL5NYSt03FsUvPR1CBXc5bQWRawKYOTRmxt2sVTYCT9r29MDIVG1KTx4Lwlqu7Pmt
 Dg++LPSTaHaIKvT649g8IkRQrYKarncaalygsW5ohgOrjeBd0YyAEuDR19oOL5gJkBbDiaybmZ6
 behMuRiC1bJ6AVjf0EWGZAXq1xn1TjumHeYynhf3PF8bDfwhNDETufYZ/VLGrV+YPGntgPbaNIA
 KTc/YIdYagYIRrKqoIQ==
X-Proofpoint-GUID: ZY8oVSq_0-Dc_y_4FWvxw-23UI_oAGcr
X-Proofpoint-ORIG-GUID: ZY8oVSq_0-Dc_y_4FWvxw-23UI_oAGcr
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2dab5d cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX4VJbqf+AvgDb
 GS10bQ1PuoWOLu4pOzHrm/4ejPLJ9OhmqVQMKVGFgTHEmfOTPod5RgkVojI8ZGyDnvcepZiFvkb
 SRwHvY3mcEjuUKVgX6hjwb5YCuyh6jc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

The page tables are owned by the domain, but they are allocated and
released as if they belonged to an attachment: msm_iommu_attach_dev()
calls msm_iommu_domain_config() on every attach, the identity attach
frees the tables when a device detaches, and msm_iommu_domain_free()
frees the struct msm_priv without touching them.

Every path that does not run exactly one attach followed by exactly one
detach therefore misbehaves. A second device attached to the same domain
re-runs alloc_io_pgtable_ops() and overwrites priv->iop, leaking the
tables the first device is still translating through, and re-initialises
priv->pgtlock while map/unmap may be holding it. A domain that is freed
without having been detached, which is what happens when a device is
moved straight to another domain, leaks its tables outright. An attach
that fails after msm_iommu_domain_config() has succeeded returns without
unwinding it, and the tables stay allocated with the domain never
recording them as programmed anywhere.

Allocate the tables on the first attach only, and free them when the
domain itself is freed rather than when a device detaches. Detaching one
device now leaves the domain usable by the devices still attached to it,
and the failed-attach and never-detached cases are covered by the free
in msm_iommu_domain_free().

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index ece7b2d4913e..31eae65abdbf 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -327,11 +327,12 @@ static struct iommu_domain *msm_iommu_domain_alloc_paging(struct device *dev)
 
 static void msm_iommu_domain_free(struct iommu_domain *domain)
 {
-	struct msm_priv *priv;
+	struct msm_priv *priv = to_msm_priv(domain);
 	unsigned long flags;
 
+	free_io_pgtable_ops(priv->iop);
+
 	spin_lock_irqsave(&msm_iommu_lock, flags);
-	priv = to_msm_priv(domain);
 	kfree(priv);
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
@@ -413,9 +414,11 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	if (!iommu)
 		return -ENODEV;
 
-	ret = msm_iommu_domain_config(priv, iommu);
-	if (ret)
-		return ret;
+	if (!priv->iop) {
+		ret = msm_iommu_domain_config(priv, iommu);
+		if (ret)
+			return ret;
+	}
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
@@ -466,7 +469,6 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 		return 0;
 
 	priv = to_msm_priv(old);
-	free_io_pgtable_ops(priv->iop);
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {

-- 
2.47.3

