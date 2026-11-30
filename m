Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796021827;
	b=U/CqJGpHcmPQL0NBpraqSGhUqhNpEuMMi9BHup03UXYMWuqqqM3zp39zV/w1ZDnkmwDh
	 Y0xr/lj8hlUw/gHVbgsSEeqB0oYJLQ6IbPoibLt0/2uyNme7OZy9LvGdaWTMkw28Zwxx9
	 pXvg5crXcKWStcsNXn9tpfEqjJcZl9IOp3LidkKfPJIwmWbdLRw5HyTvADmXRh2peuVyC
	 2NIUeETGe3RGio8z2YrERatfTcDVH+4oo6LNxXAeZcVG/dxrUL84J4yxuv0u4mQcjTuqg
	 4pNc+xJh1NTUfSqNXM+oPis/jeSiOoEYNyoFX9L0S8IijpcKrNPUa1iABvCVlUQpIyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796021827;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
	b=2SFI7pbxT0yx8jR938sp6m+laS+HVmut1DevnE7+B8rMRDkLCDQefq1zQWELc6Xyz5T8
	 CqG/A+XOFC8E+KPL2sF1zcg8LuUKFr+z2q+B76zRjQvIHYnWFV4Q951vqDH7Zriet3IDi
	 C2Hxq/z3E3pNoSseHy6Bklmz3qKS88YcrE5QzgayTxRzbgypIcvccbPzkhPLzfpbnS15+
	 l42z0LuJWBCu42hQ1pKYkfjsfh+1OHVE5W8SSa1erGpQv88z4XhQEGvjI+0x9UkY/hRma
	 xi1SKFh8LttwR5qnvi165V4/FxX43c3gmwpDyUGVgZ3bnXTqwIuEy8QKeEiE2SgREEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3jsKl1m;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac+b3JpA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5616A606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5616A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Q3jsKl1m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ac+b3JpA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GEwF2039511
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=; b=Q3jsKl1m9EzL9KTU
	cEOP1IZr1dpb1TYj3SmfpkFWpZkYBjpQ8hPb+j7MytWugrcr6bRMBRbV5tmFxDsX
	3i44CZHkPrO9vBfi1cRgrQBl0q2lrjU6nRx36ncQJ5JZCg4YivzAse3UzC6wTeg6
	5kwKaan9H1J8s1Wp1xec+u3MSJ4YthMQpyFklemEsZvdgioUFuqymEFNZjogW2h5
	v/M5+54jq2+jkd9E7Y+Bzi3IvWW7XMiATc+A7D/dazbddEyDj/HZTs/x/fWt1AM2
	qImvXMT62Jj6ZnYOttOP0b6KxK0dony3QHtFENP6AAQ7nFfcq+z0MHGgHf4CK631
	TanNRA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurbct-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 06:57:06 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3ae19907a31so9735215a91.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 22:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796021826; x=1796626626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
        b=ac+b3JpAyfspal6GYhTzPiYd9i3UxH5YrNdCxyV7CjY3x2Z4on81Xik62TEQ5gVQYR
         4Kn17mvtQgMpWarYm0uV7jdKda0L6lJpmvO4cX7/NPr3H3YFWfJjijSbxgL/q94k5XzJ
         bYNJbAERjCBfJQItg/n3SDHp4D0enF9Y1bPnWH5R9YOQHg+kfeoffdnKttJO5qH1N9jA
         lFZ0d5NNRYktc/35dBSgRkGzoi76EWmmpNCTmMTlaLtclz+Nnt26GVHzViTHB3PVTLPj
         KvHmuFwKmc0OwiTvrUmI0szRK7hsHEACQ6Mt/KVR199pvGQFsDqJ4SqSj9ym+YTjMO5a
         owEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796021826; x=1796626626;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VQBWgyfQBvrrl3E8zE9wc4AkHxrwdm8ENovbjXBI800=;
        b=0P4aY0mxs++1lBknM2c3PqCnlAZ2IU/sNwbSgeaw1BtFCWqeGEej2DKc/96/gFaQWA
         aJOQ80hWW4cSDya6WyaiSnV40c5S3giiy3diZaaDaCM2uOZECf9C19ImxZy8syNzcB1B
         K+EM7WkINwvuH30MimqZwLvv0GETRyJVPNu3YCVCSuGb5Bwj+WZk7iPGYJFwAEVoMypo
         iluMz81hCLguiVooU9lpHk6YU1LZ5B2ZbxP+TyjTqXnmb1QJZX3KLODnEVyG131FlqpQ
         6gHPRihusIEl8YNJHk/W8qwPE+I/YSYG++hmuFd2UhPcNAOqMHciWK9hFrbUJ8UbCtZF
         1aFg==
X-Gm-Message-State: APuU4Z9Cq6Tu528yp0mx3j52me9B1bupXf/6xt9eOn1H9SgEcTdOs0Rp
	lJyaZ0PIirDQc7p4LqelAiP96XJC1CnU8wL3imegZNKSJTRuiwpLBo0hDsW4NISLdgNFMRxfkOI
	3iEeW3z1FhRYEq7jkQqGppuokbCER/7US1rJMENZfWtn8q8eAGd2DGjGby/nW2lhn0llz
X-Gm-Gg: AZFdTZeik/qez5X27h/qEc/F2szVo0YU7k7x9pVJJeLNcmzcwVJrb5aThVw93mYyYZl
	NewFgz+PTOST5kmg0n/a1US0V1u4j7cZ8MvrOoNvATrkussbRqXGMUvtZczmYCF2uCHqqDiqHdJ
	zWzczXojJvHLwRNUvipYX23yi1NjOl6TgTh+u0FM4Hkm8AfK4kk3ryr1UIA9EraJ71eSbxZJ0Hb
	NJGqnDrzk7ZqfNysZ1vlm3iKIZUa6f+zYCtEiKMbmOSxmRIgIdCzfWMwte4O5YOODgxFW4NdVpX
	/8lW2ctfCQqR1F89ljkzv/JzC5JB01zYXJiiW/iqs37jdAiSQE6iHHMtLLy/o25PpxDwN6OOY8q
	+g2o/tL6ej1/RPhRH+HY+JbIMcPH6EvWOGE2tr9IkaoyoZucQ0ycqOt5AbH9qKg2MpcF0nuy2xm
	gx9pBmmm7Li4+73aX6ednKZT8E
X-Received: by 2002:a17:90b:4b85:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b41c7bc5d5mr22229578a91.4.1796021825949;
        Sun, 29 Nov 2026 22:57:05 -0800 (PST)
X-Received: by 2002:a17:90b:4b85:b0:3ac:b6eb:e0de with SMTP id 98e67ed59e1d1-3b41c7bc5d5mr22229554a91.4.1796021825441;
        Sun, 29 Nov 2026 22:57:05 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5639e13f7sm8537270a91.12.2026.11.29.22.56.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:57:05 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, quic_kalyant@quicinc.com,
        quic_vpolimer@quicinc.com, quic_khsieh@quicinc.com,
        jordan@cosmicpenguin.net, konradybcio@kernel.org,
        akhilpo@oss.qualcomm.com, antomani103@gmail.com,
        smasetty@codeaurora.org
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, yuanjie.yang@oss.qualcomm.com,
        tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: [PATCH 3/9] drm/msm: unpin the fbdev buffer when the fbdev is destroyed
Date: Mon, 30 Nov 2026 14:55:06 +0800
Message-ID: <20261130-dpu_unbind_rebind_display-v1-3-c335387de1bb@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
References: <20261130-dpu_unbind_rebind_display-v1-0-c335387de1bb@oss.qualcomm.com>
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
X-Proofpoint-GUID: No4o-cHOkmH87cPXr7Ob-mU4TXt87afn
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d1e42 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Wrj8nZ1zA467CsOpTG8A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfX5JO9TkeR7mDE
 9ZoyAp5krJmzpNUxabF3foOSWgi9vZE/BlSEufUsb/9QjPlmRjRmjQQWyQmCSuP06Fp9TK/xSPD
 aEmVBEvPzjcIUVVqzN7fhdXkq1oyMCD4XqVzwivvgYupguY5eCIlIY1EGLay66DMBy7GYaOJScX
 ZfJtnsujI3SpvI7sBzib+JD2C4Yz5OCkuIgRz3Qhzluibdlrxl8p5tO+sbj7kCcPq7Ef7ltNm2A
 oQF7ikhj+N1xPPtlL0YBHolUZaxMeDtnY99ylHmkBLI95lCot9bHtGDO4e0QA0gV/nQtH5EvMp9
 k/GWODwo3IJpM/8rqgUIalnjyvtdb/EJR4CpX2xakaJFjyBDTTIhdnil/cj9A9qKYTcCYz/uWm3
 iImntGQJQnB8T3ps4DwAPQAuI+PDOx3OdR5P5/l8GpeUTXnuXOz9CReyrwKVTP5uWBtU8jKgSLS
 AbvBGGwBURclq+d6UAw==
X-Proofpoint-ORIG-GUID: No4o-cHOkmH87cPXr7Ob-mU4TXt87afn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyNyBTYWx0ZWRfXxY8v8oEaEJmh
 KYTOcTK10MJm97PF3tuUhTzMPL2DlIrdDXbWXJ6DG+4orIXXOnDCYeaokiaoCH/VQkgXfElHnjy
 RSO1yivp5EfpmWP1Y953YX9SWwhBh/4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300027

msm_fbdev_driver_fbdev_probe() pins the scanout buffer, but
msm_fbdev_fb_destroy() never unpins it, so every unbind frees a pinned
object:

  WARNING: drivers/gpu/drm/msm/msm_gem.c:173 at update_lru_locked+0x98/0xa8
   msm_gem_free_object+0x1d0/0x260
   drm_client_buffer_delete+0xdc/0x108
   msm_fbdev_fb_destroy+0x5c/0x80

Drop the pin before deleting the client buffer. For the KMS VM,
msm_gem_unpin_iova() only drops the object pin, so do that directly with
msm_gem_unpin_locked(), as msm_gem_put_vaddr() does for the vmap.

Fixes: 9fe041f6fdfe ("drm/msm: Add msm_gem_get_and_pin_iova()")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_fbdev.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_fbdev.c b/drivers/gpu/drm/msm/msm_fbdev.c
index f37cc3f97a21..e73792d6d5b1 100644
--- a/drivers/gpu/drm/msm/msm_fbdev.c
+++ b/drivers/gpu/drm/msm/msm_fbdev.c
@@ -48,6 +48,9 @@ static void msm_fbdev_fb_destroy(struct fb_info *info)
 	drm_fb_helper_fini(helper);
 
 	msm_gem_put_vaddr(bo);
+	msm_gem_lock(bo);
+	msm_gem_unpin_locked(bo);
+	msm_gem_unlock(bo);
 
 	drm_client_buffer_delete(helper->buffer);
 	drm_client_release(&helper->client);

-- 
2.43.0
