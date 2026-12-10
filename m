Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796946157;
	b=I9mR0XCIkfaFrvLrw4JMMDQpVfG3PtnkZUm55zU++9rb9r1Pkl7boJnY51Y7yoidRwEx
	 isfN8X9jdDiN3O9afoAP9MR+YWHeuMlxcK8At4TrbrMPV4kyBFZaXyzTTR/o/8ASOp66I
	 S0+9qZXvmrjnSX/L63hQIQszekVDALZPqNE3mpVqP41qlubV0EK/Y0ozcH5RZGi1GKFy+
	 iTIE5daBHh3MBS3lYkfqHSMxCaSClP9f/iDWliNZyh9Rh7YOCaRAOFN/ennYmrb0Y90BQ
	 MhKmWHKdrBueg5wP+WAPX40ufSmglu98TrNpj9x+Z4eHsQv7pAmDGt1YpanMJfa5KIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796946157;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
	b=DDKAyVAvectkq/Ogw2QflXgw//ULdTEqDK7Sz5oSI16oct7S/EZzVmvCq79STveqB/9D
	 G1VWsb1Nw6k9JLjUGYD3oWdEpg1UHuyf8aYOIgS9EJfs/fK9I6mqo6Q68su64PPFaRStN
	 DKynIQQkkplSCtsQo+owkq97bz/3OAt9Iru7RrgYI1uT3s1MTilw04CGzy5DOoZBmJr2R
	 5XmKBmpdrYHwvx4ttLpuPlfxsZV0lMm0QufkCIc+LKcWubM+SOcC2YjBY8gi1OzCMp59h
	 tZ3CPWv3KWDZVdLPmW2lN6+NhtnEp+ZrB0p69lBleIvLHmDYJVChzXtsJFCPRwGWkkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="H1sN4f/J";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmRbXwRX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32689606A68D
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32689606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=H1sN4f/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GmRbXwRX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAKtHFa1529059
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9bT5TcLeHXV
	EtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=; b=H1sN4f/JKVBjztjkQ6DioWDYNeY
	TlRmxZ5HN3YXz7LvLzhltbwtXY0amehzcV8EBD65PWrLJVXKFFu9Ql8QGwE3Eohx
	yBl39gnhgHmDHvBE6LvGN/lGcu/tdzsrtQ484ahigHx9APgKJ+IffDPqapPpZlcI
	f7C0vPG4fUsCFNXUD10P5T9G09U6SKXqudsr8CS9msLPYO5F3XEjdHhWAprisgDn
	++Z1BvhIbE2ZG8Nj2hbxPuD27/9eQHodI6mRMHrioxIpqR9cJWaEToMMozemozud
	vi83h/1Gg39hftxOHoH6FmRW+uqDdM0FMtSI2xIS3i0nh+FK2OyvcHna69A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htgg5k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 23:42:35 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f08491d837so483285ad.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 15:42:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796946154; x=1797550954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
        b=GmRbXwRXj718gCiAC6TJZEgGZemyHDMdCrGN7ymTQrm+3tX2d8kmcLxtJVrbN3ySGi
         BlrhmKtrV/OuHDien7IlgMkrTk3GgMj3eEjVwW3ELytYH8MarUwA5QpUzSK+c+/xBLeG
         NHqFHKTzKk1P8nFRtxiC5guD0kzgiV8Y4E0t4Wz+jQmaTfVNXB1/hYZgEszfkElk0xBZ
         RTIbukAQ1US0NTyce3bBRRv0zJudXsiTtUWEre1rwW+F2zBiVETuldw9ZpP+cdCMkLU5
         aQEHltd3+2RVQAPGsuZPzYxAvk+gSycQ9hNy9n1+poAKtY8GH0ZT08XXSHk08Lrc2ryI
         MS7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796946154; x=1797550954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9bT5TcLeHXVEtMaXAUB7EFaobWNnI0VCxGJAMj0Yqic=;
        b=LPDFljM7NoCB+kiIZfJsVjMxnFhw3ZHbVO6q14yHmSizRsc1Yo8Sy33tp8BYcOZ9lk
         KpwX9lPm47pbwz3N1ID2vPvDCZ3qrrmlSA8jRjo/wttXLbQ0vI7X4GM5fc+/uDoArUN9
         61txkVkx9FdaCFbqwJNni4bksJDlFsj9FZ/6Racop0ldY51zEr8cCLcY/tQyJI4/bOtK
         VPbX6JoSnvUGScU3l9cU8WG/LxnD4Wg2U5vgC5rzIdvmQW9cDjxQdzNjC+Mkgrn4B7zm
         7jkhno180rSEOfbDONlBNEvbtcDWAZn1/Fn5I5gnw72bpJAyYdpCb1OSX3/4Kg9IrkGf
         fmxQ==
X-Forwarded-Encrypted: i=1; AL+hErG8Q77bYqcWPm56CTBJHXCvBaR2rNQF09VHKyh8JqyAO9KpcPHACWjJChjJXxT3aVUVc2GLZFBKC5J51g7E@vger.kernel.org
X-Gm-Message-State: AB4q+uEnagF5hbBhbYQnnTosa0+ZRratXLyUzUaQShIeFVJSvJs2Ec4u
	eVdC8imIjN0653WcbVL8/yFRCxVxXZxWYoGRnzrh0TnYGL3ROonrLaUuyJN3gchhEC4nimJ7sqC
	Zy8l39eAS6j2U4NNIPDKhbzhr5WwYktXfNSnApxFZdMY6I8DgNs1fAzhdimNGi1cna+xD
X-Gm-Gg: AZFdTZc73w0thZ12YeWSFJPyvqU2UneKnhzH0vZg/p7ZP7LnpZ5VpJAjxoleEygGyYC
	IEZNBkrl2bbXRS2T9483yC3MsMyqVMqaK72Cwme0B352aPcmAriDdebXKiwif3o5KH4JD+wnpZp
	dMtzjQ+S+RG0Y4a+RE5/HJTG5Xj+7V/N0dl5mLAqeFj7oyklfZQjAsM3tsQXPEF/EUGr5fGOpfx
	36nrb/42CIDZfIeEoj1e6TxfRSa4tA9wmHsAmckHhCVoNRR+udhVCwlKjxNWlE9LNAnrl6iXScM
	5e8gTSP/ndtj3FLLWrvZYdh3zvxHTpMb9C3mStFlJMjKGnOD6a9ZKY9uM2mNmLAoKGnGc4pGKF7
	dBKEJcRwQa77PM+z65vZFEMQr1dcDk5C6NGQW1nJnhqyIpA6lEPGLac2sxd4YeU4ajcmoL/Bi0J
	LaQjZTKKBOZCCQrT27+WLKEFEfHzegtiz/sJiTfmvnEi+p3ogZ48lfrEAAt/Xl
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr8298575ad.44.1796946153639;
        Thu, 10 Dec 2026 15:42:33 -0800 (PST)
X-Received: by 2002:a17:903:120b:b0:2ed:1b26:2bf5 with SMTP id d9443c01a7336-2f47ba082cdmr8298445ad.44.1796946153182;
        Thu, 10 Dec 2026 15:42:33 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d513csm3155155ad.10.2026.12.10.15.42.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:42:32 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK),
        linux-kernel@vger.kernel.org (open list)
Subject: [PATCH v3 2/7] dma-buf: Add some cleanup
Date: Thu, 10 Dec 2026 15:42:09 -0800
Message-ID: <20261210234218.19900-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfXwb9+/QqOzp2Z
 KS6lP0ty8tZW78degQZYfcDdwGLqhnqn7A2t9+DuZpUvRVgKLbPmqVmT033htygY4EQ+FBsAt2b
 yxpbbC08uL1thrD5ZYoxWizC2SIiGE75K5G81Gqjsu1qpre+iDeLM6zlEWeELcuCYf26j5rDGvd
 j9yiKFqGLne+1uZ/9WuB1jj/po/8Hf+FlPbpQU9FvFfp8ZkzdGUImXaF5/40xurNVwm3Q6ihgEK
 itmzW9DD1d0nvaQt0+sa/IldFoacf1OZj1yCW4iY9PRWDNQSrbVLzdd8tn/d0JHbhjjKedEvKez
 THT7rb8SHDQvemx1IJYrIwSAGEQY7xfSdPkQrinedq9UudJbK9Od3rFVx+EsllWtrNZT+jhNNyr
 66wxeazyM3uiotFokMRZj4r7xXOaWJ0Pa8GkEatsyMCU9cBjQ3Ap+KJt+SRaM/NEkRvFYv4yZtv
 3Z2v2GX6gJ4ikQVUM6g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA5NCBTYWx0ZWRfX777i+8Ravi7g
 or6ao0B3CM5UMFu5Smk63tG28n61Cy6Qp4+Eq+vlDfmfLorw51XaHoIT/blvv+tPWLkTdA1j3lx
 N3gORx+XoL+KI7zdrEN3S+Py4v/WzTA=
X-Proofpoint-ORIG-GUID: SgPjBklLW7fVY4qHOCReAC9KMst9HSLc
X-Proofpoint-GUID: SgPjBklLW7fVY4qHOCReAC9KMst9HSLc
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1b38eb cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=VOolQKjqcHa52rGnd3QA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100094

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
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

