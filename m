Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798559391;
	b=g6xKRLMzcP281ZBtT477R0DfQwZE/KN/6cITF3eOF4lmVYZGGij1QHdBT1D+ARuX9OP8
	 grUf7f/H1l4ZdKwQfLNwDP2eRrQiLbzMSyuEPpa4K1PJEiC3UWr7PGg5SWXhjGPzVsCYZ
	 +mG7eldpPut99bK7GcQB+x8KwpbJj8FXcul4kvox2vIm2E4nHTCsZcRs3r8afrNzGyvlx
	 MREsbOTYZ8Yn1TE2HbZTyP/wBbLrvpvnTkgcJQwIUKgr8v3JGbWuIRA+HSvwjkeMkb9Rz
	 GnEeNxR3KizZvFW3xQrIlguurXoSEW9Isqy1CfHUbPBT0tVsK9H+7Ql5DPgS63KID4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798559391;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
	b=sTLq/5Z4c3ovFSjXXnP/7tRvrQ0ga/8QEmbULCPECic8xE15V5Ce0me5wU5WOKg7WC1X
	 9Pspd4YggjTKHWCNHSHnZrbQM2ZZJ4VCKBjW8dIkyJA8VYR4nbRxY4aQGoftTJnnN0RR/
	 fSYP1Lt1uCheCOmLAV6jJgGC4RBdsIbSzB/P6Oj9L9i6jV/HurYcHJVo8P8CTUdpQ2FEN
	 nt2EpjT7kyydiPiWt4hcv197vuD6iCwnoZ9G0EhMloIyFJ5NGuBfel4fGA+O9bplGpdCT
	 a4Tjw899Ca7ZbyXl3+AutlRPBOwYP9EaKO45aYL+9IN4edXdIzk3+7Q2KHHA7M0HtaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HthFVXA9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fxa/YjoL";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0C88606A68C
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0C88606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HthFVXA9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fxa/YjoL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFVerm098063
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=; b=HthFVXA9b5Dhfy+B
	DU90OmqsC7vE8mi6L7MyDz7VfZMCAIjsB/43NmAWoB2uqYS7NLs7FQ+mx2rho2Lv
	N1cmAhSUAKJI7rS6PmXLC7M86pbg8mNDcrVSgVlScCdyAy6/beYaCzSTiW+rXyJp
	sky2AlF5t3qf/06gPy6z8S62QGIfT+5VF3rnJ/MF8sVdiu/lxQTiZYpbWrzRQN+R
	qViNfzPKWJyyV0za1lxA9BTZy8+sOIYnWLnjU7QLbj2e8b0eb7DgPBfPL/D2F7vX
	UWZF8YNquknt1tq6UMwwDc2ARm+W6LnmJklv1uNT5YIanxKIiWJFdzy6GtY5RZPb
	U89e8w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp9euf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 15:49:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bcb3eec85aso657665a91.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 07:49:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798559389; x=1799164189; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
        b=Fxa/YjoLRseXugQU8cvV5bEQXi48EaVPsXmEvvDR0YuABCGwbpVMJjhGruIKK7xvzz
         F7+1C7SXpsFCQ5rHHCHKkYPVBeVKI9pIeUWxwY741Og6zjJKGyREmeFiPVpYTeXOQyP3
         b2xQY/s43tol7pYBnZPlh3SFIuNQ26i3+SICal/YxyEKFt+MN3OKrbReTV/TRhpLAhsy
         OFT+AwK5sR1dYmnocoObWRB18E2Zz7nL7/J81drVbljKcHkZ8k6+y6+olEPkT3B/evdG
         LVpab7xPwMqMG0zw7G2emwVX08snxau+Vy6O6VbW76V8J1q6RTN9LMS9ZTZH3SaO0cyN
         9YNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798559389; x=1799164189;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7BjT9fcMP64APzqfZHmy/GBEDLdKltt0MTU/f5z6nyM=;
        b=itT1EtdUL5oi3cT2DhjNnCTOWegcc0dF8VG18DYKURTud5dKfo1KnJq5+i55p7axcG
         j16XncgoCSabRXNJcLDr6ZfppnU7K/rW44o+s2IW11DKadY0JJNW5qrTVBKdqnfKV/GB
         NPPa5V+do2tkei3ZS5/9zuNwIiOh6PZylvyusHMFchSctEJUlHl3IhCFgIWoGUG9IIAk
         9scBvQ/JqfaRJiH3VgsBelxrIrieVY2WbA6papqTbhde384p11aJjhKo6TRjQQW2kdbG
         jSwZNbChAJ52ZJWkhTPDkVpU04IIhCrVgVAMqZNyJoQRwRN7wvjJyGa4yu0iqCJkVc2D
         Ho4A==
X-Gm-Message-State: AB4q+uGHE7oW9N7Q7uMDCAWOtlG8gOvygKusWwfzTyYRWJ3p5mP1KwM4
	iMn3NdS6u+mf8IjWovZf4MuxbxRuNZczZiD3u9MfIochTrFYWjpqoIxTMVD6gI3KsUmGy5JzJ5z
	6pgPB7tmI0VULPQEauGDzYTQcx0riXDaHQHw3VpAOfm8VNJrADwTqp5TCCZ3QZy+SeTWKnqPUdI
	hl
X-Gm-Gg: AZFdTZd1FqR/UpRu2a7sXjpGPbRQ+1e/h+nR2Nl2cNfibJoAoBPz7iY3vCX3QZWQeWV
	9xkwRzmM3oD6C0I5xfdq2tYTe2ltSKfkUfeMzxHMkgezswPP+ar0EDmLb0jc1UoC96Liwgz+nTn
	Cg0Li6cL+NY7fRQYT3CsxphoN4nVr18RbAocGR6MPcrAmznGSas2oWcHZ7hr93fEApCrqCvw8eZ
	xxb4ckCEoeghA+1eUZPx6AyqokZOOmaWmZGK1zef0kRbqetPkwKLOdtcdjYN0a7wePCLNNwW01+
	7q5hwVrrUEaiyZBjvO/2CJSiO3QG4s2BF7wxVZYcPG8mJ3ZRzA5O20fBfIATIDHNN0nkTmI8FMF
	PGtQfrt0eYtb/WEMSKrfDU2L5Ccqa7aFMrUQs+2mMvLXWW1vKiEVb3dfJm2/PHBEMxd81YNSrfz
	0HfzZ4TRVWAA==
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3bbbaead3b1mr11865083a91.1.1798559388599;
        Tue, 29 Dec 2026 07:49:48 -0800 (PST)
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3bbbaead3b1mr11865062a91.1.1798559388078;
        Tue, 29 Dec 2026 07:49:48 -0800 (PST)
Received: from hu-mahap-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm49368658a91.17.2026.12.29.07.49.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:49:47 -0800 (PST)
From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 21:19:21 +0530
Subject: [PATCH v5 2/6] drm/msm/dpu: do not assume a merged datapath when
 validating mode clock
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
Message-Id: <20261229-lm_fixes_final-v5-2-a8f2cdba78cd@oss.qualcomm.com>
References: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
In-Reply-To: <20261229-lm_fixes_final-v5-0-a8f2cdba78cd@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798559372; l=1620;
 i=mahadevan.p@oss.qualcomm.com; s=20250923; h=from:subject:message-id;
 bh=7YqCy8O61Yh7IKGieQe6k5bLrfUr5QWhNz5HCLtWhPk=;
 b=pmqhWgosHqRnKqJk7FafTpAmLPt9yIp0ECJWqvU/9yhz0S/tEsRM320liSZnDRJDB3uouU9TN
 En5yl2BHArIA2zfqcY0rkJPDLMusd8PIxW6EbH6+qmheincuXjEIpWJ
X-Developer-Key: i=mahadevan.p@oss.qualcomm.com; a=ed25519;
 pk=wed9wuAek0VbCYfkANx7ujIG4VY0XfCYrffFKPN2p0Y=
X-Proofpoint-GUID: 1g515-qH2aFObSVpS9Aox5twhaZoxTAU
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXxWKYsw0Abket
 ambl61/u2RDigWRVXBrANT++e4+s4ozIQYZ6qpkYXhrvl3IzDriViF9BeGGotmtN/Nombu8GZE5
 axoA0zaNR0LnA7fs75GC1MvdTfBDkho=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfXycglmKqxc80N
 2WOMzpQWmK8bkDMWV/NsBcM4UcT+mqh1TwilLGAODV/xgiEIpwWiLOt0RaVq3epRueMTkkENu5H
 2AAuqSfjgZLIyF+ZZNkZttuGovQ79QJE8rlhsBQ0O5fIzej2eET1kvhkfw/CiVUgiVr/bWLHc9Q
 Q/doW39qM8o0axOKSL32psMSYj3/IMfJtzNV4aaId1upj5zVPpt1H+4ijuNKy5UI+0M9kq2xoMo
 fuTUApyud16IvrXYvb/esJGguXuteM3BCYKx3Rxuxc0km1G7DE52SyU3tC8MKe1TynFKFxVMihi
 zTXHv+ILEiHSHwGfQiffh3f3FFykiOrOq42VrVqtlco4vsJR6CdcZHVfndcYSYMH5AELR3M6FDl
 jwQRHRawz07UNAULGESjBXnpsv74AVayxOlsb2YsneLj1BNW5809wyk8JZJBvztxO/y+9JNgIPb
 GGnBv5C8x2BxWLmM9zA==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33d69d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=nDKeDdROtNiGmcSYc70A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 1g515-qH2aFObSVpS9Aox5twhaZoxTAU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

dpu_crtc_mode_valid() halves the adjusted mode clock whenever the
hardware has a 3d_mux block, assuming the mode will be driven by two
layer mixers. Modes no wider than MAX_HDISPLAY_SPLIT are driven by a
single mixer, so for those the check permits twice the pixel rate the
datapath can sustain.

Divide by the mixer count the mode will really be driven by, as reported
by dpu_crtc_num_lm_for_mode(). Split modes still get the halved rate,
single mixer modes are held to what one mixer sustains, and parts
without a 3d_mux divide by one.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 241e0e5f1043..361d296da8b0 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -10,6 +10,7 @@
 #include <linux/sort.h>
 #include <linux/debugfs.h>
 #include <linux/ktime.h>
+#include <linux/math64.h>
 #include <linux/bits.h>
 
 #include <drm/drm_atomic.h>
@@ -1657,8 +1658,8 @@ static enum drm_mode_status dpu_crtc_mode_valid(struct drm_crtc *crtc,
 	adjusted_mode_clk = dpu_core_perf_adjusted_mode_clk(mode->clock,
 							    dpu_kms->perf.perf_cfg);
 
-	if (dpu_kms->catalog->caps->has_3d_merge)
-		adjusted_mode_clk /= 2;
+	adjusted_mode_clk = div_u64(adjusted_mode_clk,
+				    dpu_crtc_num_lm_for_mode(dpu_kms, mode));
 
 	/*
 	 * The given mode, adjusted for the perf clock factor, should not exceed

-- 
2.34.1

