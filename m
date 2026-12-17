Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530406;
	b=1q0lm/EU85NjyxpDubgrZQHxB0csgdfUTgryrDRqlrtpBf8y8z3Xh1BlfKFqy0Qyh0Y/
	 FYkUTTLBjGMy+GhGcPSSxvsxNaZHFcnvP7xNlYicXqrWMyJS0LU5ltbrAMG1oVjoJmnsO
	 2WLFEJrJX4K9kx8fp/iUFk3iHfUqaXsHG6JOIp8VQGxqpabmFs/rl275y8SLNAjFxxjUY
	 5g4y2k+qelym3gkSSbgGGGgqlWhBfSpx/T5uwyDSo835wNf1Pdicq+mZZ+MwujzTfKMSZ
	 2d6ZkaO85R83sLginn6SU0ShsZvf7eWuC1SYN//38Aik9RRbUA6xKnuJir59KPnGhBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530406;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
	b=wKB6pm/FY6GqmuI0hYSD75c+28S6t6PqORQ/L9ZfvITCnw1o+Tsaat7qvt4M0QflBmGq
	 D9w23m8e6cyAqrZkkZN3bVsXL1v2afsLz3qZLi4NRLE5LgC8nLbIzK2Yg6TXWH558yDqe
	 Ns7/bYAf4ClhPk9RmjZZ+7iKSKu9Xb5wQCVZQfZJWZjp1OapDnLRwLeVZ8JLRdR9qmUGm
	 sm0XSJlQNRYiJ9W5gvQHTcBWHE5QpVaJIupavjnMGvpYxYh9WVOp+GyVijb3kEJSxCuca
	 IRUI1FQGVTzLyAn7SCu1FS2005Groy2nCoapuTwwUpIxazBhgWNDzaA+ercRPyS3qUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f6pcXx/K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwUfb2nN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A58B606A688
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A58B606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f6pcXx/K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwUfb2nN
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8lLv674035
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=; b=f6pcXx/KZcK1bWdP
	i+/hFBW5ukgidznbI9N/WM1a3V1y979a5knJHhQ5nHFDuV42R1L4le7zBhwiEiir
	iqzNtVknxwwxXHOBdwElWRAZvXfuEmbKLJLS/O/APKTKTrpV7TOCFsdNct4/us4Y
	I6lk1HyXJLAmraNfzB0OaTs327VbgkmypxhScDlLfCFFkzrSIuTRFdKRjXK52zkn
	cpJ0OPdFZ/EtqEldCbhN4fKdHWtHtRHfgweNDlnLsRvY69iEKU6jEuXvOaZ5TSv1
	/APot91dUkgJHtwK6iVTEMzfTLSt1G9cI0W1P6mm9oDMG45scUZHTU6PEhPoO1Xw
	oFeDPQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce9yr9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:04 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b42ebf632cso929089a91.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530404; x=1798135204; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=cwUfb2nNURBOo7letO67pgIxeC8e5fFiThkZROqfEpQGZip1iZVWezirfHvFYrnmsc
         R3Po1bKo3J6Uw6gG0676wf8qCTVBOtEAgYAGfp5KdI/vmwpp4jGg+7MAx852/ipW4b55
         b70V3kHxBDHq9Fiv23jRPZRsTn1t91JiBVQTU9YnzxV9Ycvkiuw1v6O6xuJsNJqtiq59
         B9eO8gNs9IKqietiRhlglvVxcY0mZT3N5oi51TiQ6CHErLjM3/qON77xXkSbZ5v88Ibj
         MHp3ugh5j2K5ybj3PrTJvAQjpW32zWIlArxxUdmIit/Ux8rfBWiAACQWvVl2Du2Ytdgm
         DLyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530404; x=1798135204;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGrRgdwJMzqCicdVwdS2QRiwR+pp1VTtfpjBPFvw+2k=;
        b=mII7h58ULGoOxDQblJOpJb7zm7qFFRgOu33Y84QC+GO2tljW2Hn9A8kiLTGDO40ujU
         t0mAxakoIfRKB+dSwS2F1C17gHggn2PIcF0l16cRTv5SE1ugIXsP8n/6BNEIs5jgKqZP
         zBnuKI7+ANXKnx6b5RdXdfnUbsW9izTF0itkvdH6GNMXd6d8thHe8zg8IszT0wJLhjHg
         DpOPsB1ng+TiDMpZ+JJ54w5lQeTU320XxFErhftYFc884gD5HXR4TWWNtUvIHY1Hb3GF
         qLNllLQUEGr6bD6hy7xlLZVbmXvzGiTTazfvIGrltStyXv3gHEnTDWAaivGhVKEEnXdV
         /CDQ==
X-Forwarded-Encrypted: i=1; AL+hErGzu01ZSBv1N+T2c5JwZzn6qiQEshFsuTKtGMFe6rvzfXi3HInxUs2J9N/OBhjvsRmOPpljeoC1yua1rhGv@vger.kernel.org
X-Gm-Message-State: AB4q+uGRXAiIx4c/zSWVLAFucSVr6lzBC3Th+DWvbWDZs+xib1ZgXIyP
	NX5nEr6XWR/rvqm6c8G61eeMwEcLzBMPMYggp4T2xANhYtbk0f0/HL2k+0rGAvbatqSkc716ZxF
	PZb/PBR33qIz8heVZ4ajVSdrIht50MQiPRHdJIqMx1OQJmtTpMBmGxpEKroPpm6VW+EiM
X-Gm-Gg: AZFdTZdDrE8cp4XjTfdsyI20xismgL+cH1UY+aOJtTWaG2UqbLOb8u3ieK9p+HgOTEi
	CMpszZT88zH/ntxn/4zZEfIQsvVOA/KOwBgsfPSq8T+7fSZr20Envvf67WRRMrA8fPxgh3K/BS1
	2s6yHzadAa/MHic5hV1Ve+ygVDDRsX3vervjLqKagB+7yRRiSjiCRRIgskjCHqkMXw7Lhe57t/r
	VMvxFRYwdBKP7I6Cth0vQZFw0gfoYwMToz3nD3GHHqn0FT3G4Saw1KSsy+hzhbdIj3N60sVMANd
	RcHOPI878hBiH++YQMySUgeF1P69GgaGoPqrlVJI5lyz0LjtX38ba1gRTqY2+HzAuXCJxqrw31V
	I13YXr5RE3gQ7qzT2zq8TLYN82xYAF+nbHWGyIlhnK2tVm3UrKkWF1o/aM7VzyDgvkXzA5biBMA
	LB5xheSElPzLHqG49AJ3kIcmYwOL3e715ooJ70tF9P0EgmsunbRHrcYcMw+38ICDRJuh1cgGTM
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b96f55a254mr1874608a91.8.1797530403853;
        Thu, 17 Dec 2026 10:00:03 -0800 (PST)
X-Received: by 2002:a17:90b:3904:b0:3b7:e592:979a with SMTP id 98e67ed59e1d1-3b96f55a254mr1874582a91.8.1797530403318;
        Thu, 17 Dec 2026 10:00:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b951712b8esm11372413a91.1.2026.12.17.10.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:02 -0800 (PST)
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
Subject: [PATCH v6 2/7] dma-buf: Add some cleanup
Date: Thu, 17 Dec 2026 09:59:48 -0800
Message-ID: <20261217175957.31567-3-robin.clark@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
References: <20261217175957.31567-1-robin.clark@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b242324 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zd2uoN0lAAAA:8 a=VOolQKjqcHa52rGnd3QA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: QH3JTbK_o1Ll7mm5E6XcYiae0uN-D0X3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX9hdbEbkTQWve
 tOldmwSItTdKtM3pYpCYDpeSvLTOa9mYsS8HE1tDul0m95nER5P9MwBAcc1r0PmKoi43Y+PLMj5
 hhqKb8sLxcqrxrmnuDNwa69eaxM0eoA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX1BuZqOrj10pj
 gp3jWn9LV7RrGy42ZtcUy5DvoEc9uBKJCiwLveAi4+X/opqButQY+ucE7sa/8+1laHkH+PPAksD
 2UqyRWoIshRMdgXtacB4+7yAHPfPaynBiOi2Ec9RYBPPKa9BFYl+3Kc/sz+PKTPpYI6AMjjPQFA
 IWKPWulaHG4fVrvst9D4l2/IDd8tXnTmkJ+MsKCIsY4YJHUHJiZHpJFbBjJv+r1X4OF5OMRvgsA
 OPiVQM7sxYbc0IMjEoUlHCsA0P3WPMzmI6SvONvCx6XTY4vh1lpr2M7BOJ4muVyxIunOgKLJef2
 80BVSwR07LlQbeafTr2vWZRgqYQR7N5Uy+kyh07w64wXkn8fHO+5prbTv0YfnqF/WeZR8R3ylta
 z8bHqgksswO2S4V7UDeU8elKdhr7dDiNDAiOLBK67UDV+IH7coVYaHD+SMt/LZujfZmJFkliYcn
 Tkgwp9BSxY48VxF9qbQ==
X-Proofpoint-GUID: QH3JTbK_o1Ll7mm5E6XcYiae0uN-D0X3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170071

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

