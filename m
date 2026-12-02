Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224555;
	b=1PWK3soQOFqqssxZd5kG9Wxi5UbHR1mKWzGWpIpCBXm8xg+6bQbY6n+I4WzusoH52Vtu
	 ae9KbeFVO4vjGGbBynGyHf9PTYwFSw29WYnZnARlJn8O6y+54ksfG86H5HdzioujhR51C
	 AAm5dXlVvEy0Q6wIWLHzserK976xsMC/88hm3k4wOkHqL9MyfkqCgH41wVLfHjUSMPZ/S
	 quMNJwdq6HjHOSt4UJaGvYVWeGnDP28iEAIRACaP99h+OidzXWRmdY2QSjzcJA4p4ngKI
	 VEt9F0Yro7HRoCAH3qxmM6Zsp05Kcjlee/hb6sZJwCh8HcbOki/sgZD3bg2Jxs+wYXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224555;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:CC:
	 In-Reply-To:References:Subject:Message-ID:Date:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:X-FB-Internal:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version;
	bh=jcSfgmWkG52j5SzWsBAm7wxU2wRrkjSvmw+p1W9atVU=;
	b=E4+pf3KM2pxTUdZGdzJo0jn6aLI7+OBATQqIW9NI97rhrIBglZRnk26k82KHzysjKW1z
	 YMuy9VB7gW7cJIgLvYM/VPWva8TxcvvE4cYpL4CM6RoMB+MXuWJDNpuVMx0z75zTuH55y
	 AeEU8Do+JXS3zA5WpxqMcDQ3eWex8OIz0k0dh7uqtnZbXh8q/0sk2wJ3XrOHHA8+FSwTs
	 0nafpRfvt1zmMvXVzBPfXSPWNs14R86YOUWwX25hfBEnp7Nnd6/KXjysWO6fx6pZyg1Dw
	 8pCion/HKl69gqK+RnqdO+RVCE6YeTooUng68LzzFoilr5fAfYSM5ErKHEJjpsGqqlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=kernel.org;
	spf=pass smtp.mailfrom=meta.com;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E9F3606A330
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:15:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E9F3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQkH73956053
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 07:15:54 -0800
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0001303.ppops.net (PPS) with ESMTPS id 4j9s4v3e9q-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:15:54 -0800 (PST)
Received: from twshared91143.16.frc2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.56; Wed, 2 Dec 2026 15:15:51 +0000
Received: from devbig197.nha3.facebook.com (localhost [IPv6:::1])
	by devbig197.nha3.facebook.com (Postfix) with ESMTP id 30B3C2FE84E77;
	Wed,  2 Dec 2026 07:15:35 -0800 (PST)
From: Keith Busch <kbusch@kernel.org>
To: <axboe@kernel.dk>, <hch@lst.de>, <sagi@grimberg.me>,
        Luke Macken
	<luke@phorex.org>
CC: <linux-nvme@lists.infradead.org>, <linux-arm-msm@vger.kernel.org>,
        <linux-kernel@vger.kernel.org>
In-Reply-To: <20261130181315.1552287-1-luke@phorex.org>
References: <20261130181315.1552287-1-luke@phorex.org>
Subject: Re: [PATCH v2] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS
 AM6B0
Message-ID: <179622453519.3405999.1728853102045167883.b4-ty@kernel.org>
Date: Wed, 2 Dec 2026 07:15:35 -0800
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
X-Mailer: b4 0.13.0
X-FB-Internal: Safe
X-Proofpoint-ORIG-GUID: vmj_3j0u_pX8yMkhnnST2H1-cS61q_B_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX2CRAJ0fdthMI
 rSLuN5dF6Fr6WxZ8/ogrOkpd8jq66+sf+TPbXoNR9M9IfrIk1m34x4DIs7qQVK3pxoNPvuh0RRf
 YIKqKbm6FA5noRZ/D95G0C1D6NCT6WobHccBzJuhsG5SiiOJ/zWMKfEFj4ln4//lfZwog3GLLR7
 sv3zGa3KnqoFjWKMaIBsW/jqcrfcFrt01VbXr/bq0EDFYVx4iqQ1XowC8XLVq++ZvDhgrdXMfB0
 1yBPtP80I7/tsDNZGX5eKNrSNSiSzXrcmv/6BVUMxr2ZeGTo0UBIpBuI/QIQP9h74B4zGyRTnyM
 RlgDOXvfpPUnzNuYrJIHXGxL+HCieJl+zQOjHXHJQmUt2TBZcsIDUSD9ufyrUCB4yqTO5B7iJnC
 I+1QhyvOyn2sS1YeWPZpQBbDf6kg0ffl4pelltf7V7cIKNmsJ3GzveuWkeLnhL/ZxtnfonE/V7h
 H91iOqnxoVM3XOZVDcg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MCBTYWx0ZWRfX1QAUKRY0hQ6/
 B8vm90saYcokBN5RphSe+Jv+twToNNmx4OT+LEt2BQaw7kWAwt/wbB444QWHsMjvK/HKbmMM8l8
 ImnGPOHnXf5M+zCLHwy4MnofwgdXVls=
X-Authority-Analysis: v=2.4 cv=c+w+0h9l c=1 sm=1 tr=0 ts=6b10362a cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_78whYxrdx1mplLwxq1U:22
 a=VwQbUJbxAAAA:8 a=a663Vskrfw-mP6g9EhIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
X-Proofpoint-GUID: vmj_3j0u_pX8yMkhnnST2H1-cS61q_B_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01

On Mon, 30 Nov 2026 11:13:15 -0700, Luke Macken wrote:
> The UMIS AM6B0 accesses memory past the end of a PRP list that
> completely fills a 256 byte small pool block. When that block is the
> last one in its dmapool page, the access lands on the next page. If that
> page isn't mapped, no IOMMU fault is logged and my ThinkPad T14s Gen 7
> (arm-smmu-v3) hangs:
> 
>   rcu: INFO: rcu_preempt detected stalls on CPUs/tasks:
>   rcu:  2-...0: (1 GPs behind) idle=e86c/1/0x4000000000000000 softirq=36187/36189 fqs=12506
> 
> [...]

Thanks, applied to nvme-7.4.

[1/1] nvme-pci: add NVME_QUIRK_DMAPOOL_ALIGN_512 for UMIS AM6B0
      commit: ddd65481541673361b23ea7efd7981f2f2242cd0
--
Keith Busch <kbusch@kernel.org>

