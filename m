Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322889;
	b=HjrYwfpzMQ90c7pymD/P8EJgjuRntMCcAdxWO8Mx60cuphu1jQv2mtxZGIpI/lgLHNFj
	 5aW167XJi1ccfFHR4n6AsUVMgmAiFWOVzJqEODd9D3zNiWgLep6J0h55U/gp34fqdCkxb
	 QQoAMWK7IUp+JU8KtzXSJ/ha5zMP7Dvsi1sSJlRrRPjYQQd4Xr2o9OIzrDfkCZMIlSBwY
	 BmuOb1+/lWYs94ciT2yjfM4Nt+5HWY1nbtoxwAjsUrcHX0pS1QD76wQP+CmgrMSR5AJjd
	 4U9vFxRrWyYVgCiAdfYbmT1iQtwFTSQDKLwxxSbDNKfDVoqZOeOnms34jwH1gKeh78A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
	b=mQxQTHlhollYzjmCYmlx2thoVozk9Ak5SK2ZQitYe/SE81BAaHrNsZ1GFSB21o5VmcCV
	 CaBGlLNhSwDVp17aIXXUDu8DCH6+Qr0+BWNkgWgTw6u4gHEiyuZmC3fqbLKFb9xJi4xdO
	 jd0J80Tjod2h6DawIKF3ktFQ56pITmSnHnYq3fPQxVKh4guJPsg1MK9p7IIfBVITzQjow
	 519Eu9HF89hErBa1pmAz15SwZWuxR2vG4hn60ZqdW5wMF94+j5S1XYLau8/xIcFmK1EkK
	 UCGzq9Kc53AluC7nxhfVeMQVSTwQqNRb9CiHp+Ywl2XYM3Aqr7X1xr4WA6YoLXOjUAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNjVIkkT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By9wjK6o;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FB4C606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FB4C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZNjVIkkT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=By9wjK6o
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GTsM3215821
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=; b=ZNjVIkkT4E22Ly1+
	NcoofW6w0aEF6SvyLKA5YCwOlXa8BkLKTqJXZFcwGf68tCxXRkVoYnTz5fmQv2+x
	tABSGMvLrmlxCAnqUNMxmrpVm+j/QpdnOR36KMkPsTTN8N93L+ycfsE/nvD3mIMV
	Ym+ZNa7dnG7ov04oLhEPCoeLoj7z6IFtMiY504oBdSn8bJ8PpCeaHeES28Rprp09
	Rx2k9IemkLqAb8L76UTaAJdKnPdz/IdUZymbwDhp0BXPtMvub0hixfGT/z+wuidE
	9BMh6fVizAPwNk7JYaKZI5eLKYdM+A8QXNfyiyI5q9yXFhV0hOlGs+sqrast/6F2
	kqW6UQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt52u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:21:28 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-382af5cfc58so1222555eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322888; x=1797927688; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=By9wjK6opzA869prOalEhblrOXA+eY7UD+nBtpjk9pH5R9ItX0KPmNwxrjJVEplfpM
         5rgZ0r98gU4S4yeRwYuHSTLSY71A4sGXvUEmNVou9/obmFWdOWVbv2GtPK3cAJoZq/CU
         8sm6/793t6WlBtA0/sZpud2GWIWyMndgJo8b57/P7mfWx6UaHo1R7R9xSVONH2HpzrYp
         Y29rQcnVbEH9N7A139xzHHIMOcLDoGEwXgIl0oNyqmelyHOGJmLsL8d+u+Uo3Nbxqawh
         fviGm3QyzdYU8ubDvn/imd/HE7qQOmZZvpe+ayl7DUpnbUIZHwQvjRnj2VFBYeelb/OP
         /Q8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322888; x=1797927688;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bKg86UWgYCiB7kO5PgGBkst/5zW6ourCGOEsE9nILAQ=;
        b=F6W3Sozn6ZLbzkyJuGlK993ieOcLGUFg75ao9O2FdfzKJQUHEJ2vvDIop3M3fh0K6r
         ou7FY+DEe8sBwGbhmRL07zys8v/dGds3MKwTyHeBh788u1M/9soyZYOxclCe4jhHq0/H
         XE+bDvVXfaOeZCXxCbLMRFXBlnMDJZ9JWC4Ks1a5srUgdgpBUfVBo+ArIvNs5AtlKL2I
         gMRvmTGBs2mksZwA6dJk1kD9FKdSL/303ktrWe87CRVjMmu9SVlyvL0Mos5vKdDh83sO
         9eCAAbhxgOuP1DLnxQ4EnRgyVJjZ+BU2PbagPbW+z7y18/fqKsh2C3wc3y1S2fFzsf2e
         5mEA==
X-Gm-Message-State: AB4q+uELbOOM8W7JVP3jxCrmDJAMCs+Tl8gSf3A8J6nkNMWa8wigSpRh
	Lk3vgEGKYit77/eHQVscvpgTUXHBwf/6RG5y2SR6DQcZ1ELzIdQZbdTg1rLl2Jkk2CcWzPO9WFh
	H2LI0eI7vk9/F4S4eNJ0QMjtg+QIUQHgFq6xv8Qms7KkTv4SEflp9SZVtQ4NPhTFSz2HA
X-Gm-Gg: AZFdTZfruQx7Xx+a1T6jL2DtDy1HHVA2XJ5Psu191D3B/nBqEwCo4+YHovRArzX6Pyi
	WecbvQA1oWOIFQf83n7WG+NeneS2LreiauGzNigwlXM1wGFay3DJ1HuvM8SDCUuLQ2Y7YRLF8en
	9NznG7vyk3EYmWfyC0szzRgKfgpVLukJCDcAje8QZ4j/Pyl38YlysvT5pTxXJI1R4jsBXtFLqpu
	82wSdhN6Nspei/pbPKb1BKzniGrSsy16bHA2fVavyzst8ByRPmiBX2tmrrhnSHvukug/CYVrB1l
	yKQtEXcyhpsMXMpeMcTS6im6OeiyFtj7Gbh9eMmAeFjIH3HklV3fhhM4eGpF/eC4Sj5gknotb93
	9ILag4F2HiqhYpCGmQXfCvkKH7ea8Rmdw1ldYFDxN0UDMtSf68bP4Yv8nlmoqxmS43IIAvug6Av
	D6N/T4+V5F5raH6w5gqKy3dEzkdkSOmztTkNTX
X-Received: by 2002:a05:7300:72c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a40ac19c0mr1979524eec.18.1797322888058;
        Tue, 15 Dec 2026 00:21:28 -0800 (PST)
X-Received: by 2002:a05:7300:72c2:b0:386:688:7f25 with SMTP id 5a478bee46e88-38a40ac19c0mr1979482eec.18.1797322887472;
        Tue, 15 Dec 2026 00:21:27 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a6739sm2562542c88.6.2026.12.15.00.21.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:21:27 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Antonino Maniscalco <antomani103@gmail.com>,
        Sharat Masetty <smasetty@codeaurora.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: [PATCH v2 2/6] drm/msm/a6xx: don't leak the SQE vmap in a6xx_ucode_check_version()
Date: Tue, 15 Dec 2026 16:19:12 +0800
Message-ID: <20261215-dpu_unbind_rebind_display-v2-2-c54133fdf882@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
References: <20261215-dpu_unbind_rebind_display-v2-0-c54133fdf882@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX02G/1YZYx1xs
 5UOwwmPeMh5WnA/lH1h2ZPC87uFME0nfDOSoBSIRVpXj++eecVnIYdpQbzd+ks4PCOv6xVtGWsL
 vPjZpiM6lSUI/XwI1u1c7z1L84ZUfBQ=
X-Proofpoint-ORIG-GUID: Yct60dfeIhsa7oMUv9-X-jd4qOSO-4oQ
X-Proofpoint-GUID: Yct60dfeIhsa7oMUv9-X-jd4qOSO-4oQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXzAz5rLxNgDB4
 UNgHXPupM55z7Y9tj7ERuX1l4XRFgXP3c5VDbjjHVHA24Pun3Pqz9tMeYAJVoS08x2SyxCIacm/
 HljAflt7KbCm5u1O8MYSZxebWI0avsTgR0mUlrpeu0+xXQzm5qraVlq2o6Kg8EDiDVPfJxjC3K0
 wZGVemqvY44EEr3rbxW8u6Bb3bk1kgwL7edFswFP0fMTw06icC9Aj/vBd9vYVO15BafZah82ka7
 xzU3RkNwfHdiRAaRqgUXgqSd86szNsmrrRlCPXdQR/6BKT5Fx4MeuAc8lfcn3agGB0pZCRHyubs
 tQhXPDsB4GrnFc+ISQWXVhuVPbySoeZfkBmV3NEveCU1O+9lRB16ijSu2m+6mk+JEyPpthS3lBM
 TlV9WquCeZlagvkJH+FREHwHFzaZOpv4meCp9/W7YUF85+6pY+NJjXvD9InB5JHZM3Z8Wyx275I
 e3FtrdMXpY9QjJriRaA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20f888 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=KQ00_ic-Em7Di-wmm10A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150033

a6xx_ucode_check_version() maps the SQE firmware BO with
msm_gem_get_vaddr(), but returns early for a7xx, a702 and a8xx without
the matching msm_gem_put_vaddr(). The BO then reaches a6xx_destroy()
still vmapped, and freeing it warns:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:912 at msm_gem_vunmap+0x78/0x88
  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8

Go through the common exit path instead.

Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
Cc: stable@vger.kernel.org
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
index b28874ef9576..f04bb03ed7d6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1001,8 +1001,11 @@ static bool a6xx_ucode_check_version(struct a6xx_gpu *a6xx_gpu,
 		return false;
 
 	/* A7xx is safe! */
-	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) || adreno_is_a8xx(adreno_gpu))
-		return true;
+	if (adreno_is_a7xx(adreno_gpu) || adreno_is_a702(adreno_gpu) ||
+	    adreno_is_a8xx(adreno_gpu)) {
+		ret = true;
+		goto out;
+	}
 
 	/*
 	 * Targets up to a640 (a618, a630 and a640) need to check for a

-- 
2.43.0
