Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458840;
	b=CmRo63YZfCUVrRZ2JDwd++P+0wHS06UyYEzKETZMt7o33xcaH9gOmvd+RBHl6dQKCx8k
	 RbrICB48LIUXSkIS67wpOX2knXqwKVNjZ8B4OtKMh0qfnu+j6XesNGJZtS9EMFiRJaG7E
	 pCVru/lnkPdeTSxu9h+XEqsUPDKbfvxa7dnP/GbwAC+oe0+8KGcAoTIPbEqeWk4OlbC20
	 Ov5oGZLbLkKp3325JG7zxAwZYtDR3yBTiVPsJKH6RDglri1uFPO3iQ/zLRSKBMNLu3Quv
	 4nxzIuwmljzjnjRXxg6Q+t9hkfIKPLWWyHg4NDnjTLGn5jWSKSbCHX4DoTO9aBxyRqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
	b=5hTf6jPEPaitunOTzJi7KeSM5RO9xadeBhR+Dvh+js4jTl/3bhgN+3ZEdMA2ZAfjBz4f
	 3sUpRAA6EA5xlWjpRWIVirms+2ZzbKM3rXPPQBW8y9Ro56ZPGmn0pkOEqKtsOlwqwnRPD
	 Ux6cgclV4IuZVMmWqBtEI7LV9BOdf2EfEKKUiwfAGBltxiEdt1JkZBqImJrDHcQNF/3qn
	 5o9HYfoOtME2qi+xGmoLoEC/V2E23Omg+6t+f/xWgJr4TR4QuiCyiI8yTyc1WMX2tdxAH
	 mcQ+b1FNTI+MrKeqyNq8Z4RhGNFIgpMy/Ocu3LWa3JhyFLLvFupFoKrg3/q2Wl/bXLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJeElU2I;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqspMwcY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F1F60A2613
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77F1F60A2613
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jJeElU2I;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bqspMwcY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6w613167136
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=jJeElU2IJm8ZGOwE
	vDQjmcDhtLCkhj3eCKDUO3pVwmd77Qavk/81tJz+boHWAFtdmQXXrLT5p/kE4Sx2
	g5trU75xoS71GyDHVECxbQQ9/n/QX99KXNqFC29nTtX01U6wEOPaNa200cdCWVK9
	zlKlYin1VnKRhPUp1egv4zqVEJ3U4sLNfDwqqwgrqJI9Lu4UFbIYNTKi7gTf6Fpq
	T1quBC3H/eYEqByIbXzI+SnWGVCJJ3fERmH5SPy0/sZ6mt6F8FoK2iCGZYwpdYbc
	h6TUMpNZVV7ZRNLu/VTOqLz4JxgK4YAUGH7XvM58hoo5b6tdS/3b+yfxNX860ALR
	0UEfWQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm0nn0kv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:18 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b60de2726bso25357a91.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458838; x=1798063638; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=bqspMwcYQcUfvLCTx6+BZsuC7qadL+XpuPQIMDMXEdR8Qm82ILj9NfhlNsz+O/CK9L
         bJC5waAoNhzoIJ8ynM0n164ah7KseWjSRUypnyO3pJ+e97nU7VfQgH47fJ8tgkOyES+j
         C45zn+YM8I+nuAp0nE4rxLCLHNQUJnoecrEFOSr9n7h5a02VdMtF2NnM5/Dlgvh0f0iz
         n7uY2JHi3DgPWoZaxydSZUuPmrtjDy5ZxHzM8Cu/nDARj0I7S4YM9SAtkfhohln4MWY7
         kz2+8ZOe7/9iM+ZOUM0hcQfXrjeFltWvnp6kjnnHE2mK2Yh1n6Q+4blg+N/BNetlQOH7
         fsjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458838; x=1798063638;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=fItpHYUuDeSzozMwXHaAi81gH6H4ziT7mOAeCzhCeFjIKvFouGM5VSpQGZlLDSDzdK
         ZvQU9g6YDN4qmshA6MrvC2UYNX4i4EbCKwUu1ORGtJf9SUuGeqWsv8iUBBoAarnwFFNR
         51x2CjF13argM/EX+IkhvLBBddevDQTg0YXU0p8E1SouKnScuIYhOw8sU3olWCKdSbLn
         89IV8kbuMzzovtCTJXcva3mJqPaEsGsF4Ptv5tBcvnLoH78qysJPHqMrwndJppEMtJ4W
         ixv2VGNcddCtQYEhVoNe1E6n0JHrAz+6M8pLNCsoMCCgj2KrAe8bRbiY4g2bIoOvQKWG
         +DbA==
X-Forwarded-Encrypted: i=1; AL+hErGhvWe5xPp/FTmRxAmQorPir0MaF2a0EehUjJjLa9uucYMy8VeGFVM/dMY5laf0mRWa23CIK7/SmMDib06E@vger.kernel.org
X-Gm-Message-State: AB4q+uGqwBaZP98Sw7dlroMrXDhPLf2+J+YEVjBXF2SzgDUC+ErEOaj2
	nkLeaSnxzfdvMB3tInj0eTDqC9sPMUdkbyEIdALGrWzqxovjYkDSNX5au24MhJVRJubilZ01yr1
	blhFad8nhCCztLG/L/bQOooDzqLoILJSPofG1C8Z/9Ji9PYSM3SdicMbVCqm1xpclfpFM
X-Gm-Gg: AZFdTZfO3w0f+snUpAT6+6mCPHJT8KGek5I43DRe7LeP1SjGHxAeEIvWmUMAAWemHFf
	OEaDN5lHgyKLsP3Pv4AUwx9Q4Ztp1hi5FRZVXCfcNGuqf/BAp5bqlRrDVxVtxvEI5Y37DskqqA+
	oS3p/zNfIdopDbxpYzGp2APBrDmcFlxDm+kaG8ejeEl9rFbNR85CZy1WUS1woc3Fv+k0JM+4uQY
	jvGm5/TgpDkC7YGUS5tXV3dXGoEfGM5KgFDKaBZ2AGJN3abdzjSPOhSLz0RvGpNA3kgReRUF0Yv
	5UI2KIbB6i7KRDZmtE/kkNUHVrUQyhh4Sj5jLDgIlM2+IJ/SMiUT85BOpntWUAHVJ8u7f4y0B9G
	d+25ga+MjWBKpoE2ojjqxul7jre1o9PVfBoa0G83RY+lKDvSxgu4GsBakGrjXl88vi5lm0vlZXZ
	LsOsMQGsfLbaeDY1vFUELe+TT077ISN5VT0j/jr3iL59Mnv9PdnyV1keWiCuKCQQIqFPT9ZZc=
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b94c9d32c0mr3052121a91.47.1797458838020;
        Wed, 16 Dec 2026 14:07:18 -0800 (PST)
X-Received: by 2002:a17:90b:41:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b94c9d32c0mr3052111a91.47.1797458837579;
        Wed, 16 Dec 2026 14:07:17 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9457f67cdsm4163619a91.0.2026.12.16.14.07.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:17 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v5 2/7] dma-buf: Add some cleanup
Date: Wed, 16 Dec 2026 14:06:52 -0800
Message-ID: <20261216220702.836602-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
References: <20261216220702.836602-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: BdLtY9q8OPsmNQaC9MTkeUJHJ8ygQCx8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX3s0MKXOxLC9S
 RM/mWGNef8gnfqkwfHHI0mvSLRFxeFjXNDQQwtU5/rK1s2Qi5W4LcpkoC7ekiMZjAQV7pF6zfrB
 xUZSnb/qa0s/GpgQZTyZ6HV3jtYY3r4vLKKJD9fesfKjdUSwzj4Ns+AC0f+aNQabsN8n5LRUT+n
 BQYcfPNK1Fg36wpO2oiyOkypbGF9wyINArwKudk06GhoobcH+0E+uN7XmprkQVsUtFD7S24xO+E
 xyJZKSTxRMvAV+4s3uuiofsrrvaQX5P9j9BB1DO2LSXmhPKKBAC2o1SJiL17nDjSaD2RU6dc7OM
 6ZWWlqFBX6RjzNDhoZrq08zQ5eJS32ajKMHllkG83cxbFxJgAr+qWKTa5eG+sSOJnzpw7UgLEcG
 aVnWqM32LyPhgjrpJpvAKxoDTGZXmnXGWOBPI+hIkzJFQ38/Rhbw98OVvkt/jABwh+RDj5p1pPf
 L7feh3x3pcfj+FogLDw==
X-Proofpoint-GUID: BdLtY9q8OPsmNQaC9MTkeUJHJ8ygQCx8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX1StD1GLm7wuu
 f2Ox6rgnh7KLSx3fdDHLckhwggM4ZQjUDBq1FO24qm2Ec/8GOIxSHpPNUqyWrRTVpyrZORjbBan
 u36i4ZUxfrp0aTrrgMgev7LHELA6+LM=
X-Authority-Analysis: v=2.4 cv=a9KlZkSF c=1 sm=1 tr=0 ts=6b230b96 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 impostorscore=0 adultscore=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
Reviewed-by: Christian König <christian.koenig@amd.com>
---
 include/linux/dma-buf.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/linux/dma-buf.h b/include/linux/dma-buf.h
index d15b2b31d3c9..16c026524578 100644
--- a/include/linux/dma-buf.h
+++ b/include/linux/dma-buf.h
@@ -571,6 +571,8 @@ void dma_buf_fd_install(struct dma_buf *dmabuf, int fd);
 struct dma_buf *dma_buf_get(int fd);
 void dma_buf_put(struct dma_buf *dmabuf);
 
+DEFINE_FREE(dma_buf, struct dma_buf *, if (!IS_ERR_OR_NULL(_T)) dma_buf_put(_T))
+
 struct sg_table *dma_buf_map_attachment(struct dma_buf_attachment *,
 					enum dma_data_direction);
 void dma_buf_unmap_attachment(struct dma_buf_attachment *, struct sg_table *,
-- 
2.56.1

