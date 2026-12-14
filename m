Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279359;
	b=N+OAjeR5zL8G94UEfcN6S29wnzDif2cNv8YZEB/lIGDrmnPEpQ0JT7suYBkGSOvKjsm9
	 Y5IT5NNp12pA40Xzj6sh/6L6G0bxvaPtkiRpzb97S1Y5gMM0QLqlqg5CBOOiSllv/PkTc
	 GHyboYPaRXN6qEhsD5o8FQoSMY7+U+Jyx/FvPi+2D0d2JX4DlF5Ou1dbqH5QYce4ntZlE
	 1h4/9ml6oxubWjaRBoSxxnyE0Q2vfvYoRzgfSK2tU1Fhhy6er8BY0fsQ+v8wcj/j2NtHn
	 eFsC7jqP1c72B9zsy7pluNUfuJyQqcDxZoOQeSORp1orrJlPQZ/XAyLlpFXE0CuJfhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279359;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
	b=2iCpnVysm5Sbi0lRRMqHs3rC8BintUfl/YI9X8h2p1O+MK7a55sAx9s6abUO8N7JWU8F
	 BbDzxRghq32Rf2hCzHTDsMtRLJRe6w+HKmXnumYN2PZSlknqqKa6/47lzB+zV7KLqMeGm
	 bD9NRpCrqYBVGOF2BClz9AVC6pENjIeGVs6q3r7wcOfoNSNAnTO9I3bOs4zynaxpz2DiK
	 yGuntqPcRUUGYOTwS0rmEs2Nf+5Rr6w+PHJ2GkEG0H0y/H6yBsq74mM1UqBTI6US8c5tF
	 +RHofJyAdra66O45c+RAJv65gaBmToQKMrr5eKtVSf/QAwMlXtApvillKSCcaFvKe3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOMxSAaj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzE9AZL3;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FF5606A681
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8FF5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZOMxSAaj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bzE9AZL3
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9O5T1831321
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hQlXqb74EkW
	bgghjEFphY4qGGMIlZwCzslzwyY67ahg=; b=ZOMxSAajIk72JU2ILXaEJegMRzV
	rzvCFn07lrKiih29HDpViw3nNXCCYnbUu3r8xsPqG/Nhkc7+povN/bbQReaqwgjO
	7Aixl1taaymsFSroxWqin2tMsqx6ETdM7+u609rd+VGrOuXsqHIS7TeYTlJnpRHc
	luBrt1HXCBgHim1BBJXmVRNdaCTJ5AO6blHG4Iuiy1/PX5/PY2E6xfXXb7tTsVWk
	4ppwQy0BnF6FfPEfHFHQTpqMbFAsTe6qQ798ar8tSNXxQYvCSdcI6yIWWG++0/9v
	Gz7sN89wulot+TS1ks38d7QVS3C5OuXmc07VdeJIomAWfkMF7RZoM6HIK7A==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsm5sv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:15:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b41aa2b9a8so2458436a91.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:15:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279357; x=1797884157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
        b=bzE9AZL3wQSZfGgwqE/m9/s16lnCCLA9lcmoZ2z9w0bsmiY1gYfWY7kNWyt9MGTSJV
         GgEf9tixA6DbNuMHJbWA5h3Oxbmt+A9In0REs5xmScyhuBtenLsV/nhiFsYMd7kJWHYQ
         rgkI7iYHysx1spEMQ2c6kjWLv6sHUr6GMecrdCx7hpbr1ftqr+olPL1D0/B1of2AKCUs
         ToAKHdJ438MUCZwdkyo5OckmzI4e92B64NpgZvkoRsAZjlz62JAH4SeRrXs4W8Ywx/9O
         JPkNXSnNa7rSxH7uwXMBf1+pn3hyGn29o5EN2RMW1ljaGp28nEpqo2oMxG8KYfDquSWZ
         FRbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279357; x=1797884157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hQlXqb74EkWbgghjEFphY4qGGMIlZwCzslzwyY67ahg=;
        b=OR6KWkhXzkydi5N+jtaQ3aRerUTdB+4bviQOkzfD60pncT5Fu5pSjNdLOPShfrwnMu
         3U6IuUSLuOdQyJmEykjb3eEQZJrbFkx99LiLbTVYbL48n0jXy4j5kLHI4eo59GpTyJU9
         kZCSHL8fOw2K0UddYQjcgs0+veQbvxNvjFZhfXLp7os016LwhTKaCHWskGQ86bY2pM0A
         YD7o1vzIWO9glLpI/Pzi1CWWU2OvwYhHX7lPcKgNYoB3HQbLNa+cpShxAziMKDui4Rj+
         yfw6fJsTXBZXNeO36CQevGAH1cxCGFwhjROQ4cjsz8ebd795B3YCCfIv2Xf7xBNSUN7i
         qJDg==
X-Forwarded-Encrypted: i=1; AL+hErG6UOuttVubMm/JDZlQP3uVKOP+o2CBpx0BbDF+MxjfgbtUf5gAOEt3IRcPJgeLUEC7mgH9caNs/M4tBasg@vger.kernel.org
X-Gm-Message-State: AB4q+uHn16hBOsTenvU0ma+e1a06Q+iNySsznn1nN4+4LHuzaGGV2keV
	WJKrD+kmA1uHtpSDwg+zh5+bIx+tL2BcKi6J5xcYyqXupmz6XUYBhC6+H8QbXfZwX+ZnBj9BkYY
	Yiu2M7CW0cxgsnzrxQbFtF994Oo3RLjr8znYsNlEOrPoV6GbpjqSRt5UtJUew+ap49Eui
X-Gm-Gg: AZFdTZdQsgfDeIkeubREn1RnwKPpa/CLLyuvewA05dowHX8DY4XGVfnICwWvYHWlieM
	fnjiS3a8+LHPhPuWHJmr53Vg2NR+/uVhmw9jONjHfPNaKbeIYXdtEnFQDsn4PjJ4j+X49aO8bp0
	Mhc8q9Bu94x74w0haSWS60RAOAG1pkBSXEsiNBJFIisdnwNCxfH6F7s0ClsPuoTIotA9oAYIM1f
	rhHuWwK6o+vlOzYKp2jRj/TJUd5cagUWMgT+xY/5uVL2J3pPIeyTrR5Be82jNCNBAsUJ9xI99kM
	TQUh877JrZTy8hSiw7Yku738t7tiNHVDXS6Cn1NatRG2XAjvqQloBCawDhFuIwOMvm2mDQz2koa
	pjWo7KBqZ0Rif9Ic7w0t+GlyUVjjMyy62cNytL2gcEmxTniThcN23Str5YqeNW7B/BBdSeTbb//
	HytXhRZ1JP7OwGF/aQPkTy55pEq2LVrHriVafH0QrCBOb26Y6IO/d3/BdRY8la
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b9314c8fadmr69968a91.48.1797279356878;
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
X-Received: by 2002:a17:90b:3944:b0:3ad:3e8:12 with SMTP id 98e67ed59e1d1-3b9314c8fadmr69947a91.48.1797279356405;
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b61f468sm1366910a91.11.2026.12.14.12.15.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:15:56 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v4 2/7] dma-buf: Add some cleanup
Date: Mon, 14 Dec 2026 12:15:37 -0800
Message-ID: <20261214201546.1569466-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX6qsjpU0jefl2
 tTKvMxnstE/3kg9mF9I/vpriznK6GFzKUgqXt+Ekv3s8C+TIUuPKY+Cf1RZnN4cgXyyXvDnKcmm
 sOobKqg74OWR11HGmUzI/gMUsMx5ts8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfXyMIgOzjKjpv4
 ICTQOH2yZvLEMYFFEvU15f3FGOXP1gSFVWcokBtyGqHhJ9LdENR71PaqQ/aZ2KlohEU1jIdiMq5
 26uEP3wzkg3IoqanX1LqhP2u2gQkYB3RXn2gjJo62BhopyyDogmgda9I7zU3f/wtexYSDEwDNwH
 5oQXPBNJNdVqhDiJ+UCBx2RbEIVQgRR3wl/VgXTXjgcA3NN7budSOZGAiY4tzxDnfR9o5kt+CdR
 CCrMHH18B9QWvvwAYMfMOcgrKm2ZLhG1h7W3bho4cWmCZ1k7IzyJwlKzprm5u9akpAGgnt6npXi
 UG+5O/tivogd1qBaCT5xMWfsQEBtiWKOhgDn9QOwQXgehsx5508fem8s7sZy/hGsFQzYqoNNCvk
 Vjdjnj2oQzL/qZeHjQe4QVOPNjkfTYPhfxOAyYmpeuSfr+ywDzIK0o5lz2AWjTiNNzcxIRZs9OC
 qIcQ1GGTEF5fL9+MFXQ==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b204e7d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=VOolQKjqcHa52rGnd3QA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: q8hI6KjenV8KX1nwCt_vvhrOSpBkWJ9O
X-Proofpoint-GUID: q8hI6KjenV8KX1nwCt_vvhrOSpBkWJ9O
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080

So we can use __free(dma_buf) for automatically dropping a dmabuf
reference when it goes out of scope.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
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

