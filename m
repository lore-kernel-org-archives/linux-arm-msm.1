Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279366;
	b=NiJxW3Bpd5ypCsMOqQpWtJPD0eVTbZpeNzlmG1D7IAP0TABEGQ08SnZwaflHVJyZyDSw
	 k9S0b6D5EnV3zGnY0++EXv13qAzcOfyGP9aO7X1XTnlGNIVYmxcdy0aVlsLkuWZZrXrQ1
	 HSb1lFr4og7Gu6Xy13ew7Od21srcbWCmLPImbmuCwTFGfh4amUAdFke34Yyeqi5jd2IgG
	 77Tw8tvAQ1SbRKUg6uQHvakFkrIc4YVMh0r0DyW7OChondgn4Q0exMbVGUaNDzL//cvvC
	 s0VuLNssQwt/CQwg2eTyZNLQUmJNhG0hfQpMiY3eIE7b1iPDit/7PTFUQ6nAKpTIMUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279366;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jTa0gfJk5vbla0rUnS+nwPbxpfWMjNGCUNuFtSLx7u0=;
	b=u/wVOtjW7+f6oYcHD68ATbl/TDCyjsJ7R+w4QZRb96hYEO53iRt3Wes/9Zo2bHg1eVee
	 Vbcaq7NJ+8brfJY2NW/kkqy0Urh79fdDE20Ar7EazZ49Ca/7Gu4H0pd9l4+c8m9Ei+lyM
	 uUnbYEvM891x4hQGVI5QC26jqJgoafivixOH0AbYn2D4t+Xv9x5/vWwoOV8AqGoF7NIzj
	 i5C6P/1eP/MLJhYp8X7NvlwofhwWLQJ8rrBTK/mpaI3Ue5umWK5TL3bkcltEkeDGTtpxk
	 9KC5AIZqqJDqCHFU4k/Wb+utgC9lrLcteXFA/hDoND0b8XXL5yryapLAy+XRVNV5KFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXV25mmH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DYv/zupq";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFE9D606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFE9D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iXV25mmH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DYv/zupq
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9Qw41831536
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=jTa0gfJk5vb
	la0rUnS+nwPbxpfWMjNGCUNuFtSLx7u0=; b=iXV25mmH1olRN0PkQGfymLM7c0X
	cJtQkuiWyvYUMU4i15p1pDQDSR69nRuY6/0wdeIoz2p8TgWDVwAsfvFI7ELu4M8x
	pQBvV5NGiGwKD8TwTiau8I5393RjGH1wubQQ9vVcC63XnFhrtmp6NkU6rSyo6cv3
	DZI4xbg1KawKEnoC54A4+Q+JCe7thbcQMi1lb5c3fFKCzAG3uKDOpr6N50ELTT6+
	Qa/t/eWZoy3ILVCE+7Da/Wbp7RsdwmflWPFiqCYQ5FQkjVNVV30BAdDJz/Uwrroe
	2QN9dLKlT7Zb6jg2htKDIIixZZ9408KND2nVOgZESGmNxKdmQlFL4MWJcXw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsm5u3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 20:16:04 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cc7361c62b9so2432006a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797279364; x=1797884164; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jTa0gfJk5vbla0rUnS+nwPbxpfWMjNGCUNuFtSLx7u0=;
        b=DYv/zupqxUqvPgnsQfwA/QznG2k6MK3TRcLkEOuBXX033FrYbdFEHlFCjGcV7Re6mV
         pDzsVV1c/IyaWUy9cHGMrYazGWWaS6BZVXNtcaZk9FwVJ/X65vDofmPv57XJ630qhXo6
         Ysr1oEFzaY/DGKASRDuCUTktU972mZ9KAKTksUsmHl6L3YhHBMbngMeDAJpT1zumv3ky
         fX0cc/JOrOQUsfRPHaRke8a/OL5VOifRAbPMcYLuYsfeqgB7bC+YHKICSA87WxyaiXwj
         GhE5CY3CqVzW2pjq2VrUExn21bWjXTzMRQp2QxXGv3hzZ2D3LqgeRAy+/GaOxIPu40Zr
         EyxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797279364; x=1797884164;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jTa0gfJk5vbla0rUnS+nwPbxpfWMjNGCUNuFtSLx7u0=;
        b=GV9suAtXsnPWkdmmDoLUZQWqiPLGUvMZmVNbqIfDVSEYH248szsZRS9jW8ciZ9G+y+
         PJcPTSyTGPsC5/5BgS17AZ93rLQ5d1S+RdVYyMxBYZB0IXhirfZOtAUWEuKnXj/EmYJS
         VSXSJBxOUpWC5T3xtaFCnGtqIaaCUAUEQoPM02/EurPWwdGD437iu6Sy2LCz/6WvPMYP
         8x/BZcxxJPlG7dkEeVYqs6aSZhBXipYC5FWstMkf/l369HSBCphWy60zuR7Fr++LU9mN
         gVF4be71B4JLl8ebRPGKQ7uOE1OeFWawuXho1YPfej9xIdh29G5yTVc1Lhst9sx+o/mU
         PaUg==
X-Forwarded-Encrypted: i=1; AL+hErFvwCPX+Hraij+78UfG5FA+mM06Jwpqj0hnlSaF2GiNNRcAA0a5AjuGVditGdzJCZhWirkv2BZb92LtAZsg@vger.kernel.org
X-Gm-Message-State: AB4q+uGOF+H53CFzOORGg/nAUbFgLvtpJ+JqDVVubojpH5Nzsba1/N5i
	DWs8Tv2YxnjwvDZxwFCv7/q4OZtTlDqmZDaSyzyiB5pM4+zpTCAkhdXA0qdiy0k203jKtOh18f8
	Cx3atxhJB0zhEHCHJB4fDlctCgArX6kShQVJ2b/ALflYTBd0P8aJy1Sc/KKa2UB+BsdAg
X-Gm-Gg: AZFdTZci4ZOwAh6dPFls4x7Y3oUR9QBnzEc332f0+9e1Zo7iyq+gFES6f2J1MEQXYPG
	zI1mHLiMbLBWyYqtNNliFZPGuETqVMFzI90BSOzH/Cv4rxsxDG8RIQvjKDvggkcpctWtnyF5sRE
	X8+/RK/wInfHO3TWDMwxm/hVpY31s/+A0Hji1sjNh2nroO4BCfvKpE4gaJhPsVmsi9QK8v9Wck7
	sidDRZ8sZqR2ESGkWh1dVKpP6v57kqUIwG80XcfxsXkVpg7uuMgkm7w4DrzCKO7LSYLLz41qXmV
	vcQqHTGv6vcSRIF8hWdx0QJzZjZnY/K1V0hhHuisA0b90lwhNk4RuA5uALiAiF8ifTUrIBUA8T3
	HKBm2HfZvEhSg++GBMY3JVkXz1hAhbjDaK4e1cx2jUpRnakIieVUwPlRhrRhC41IO4PuGDnlTWe
	RWrwOOeDtzytkXaJyk9NzQavQaRgFw+GQLbdRbpYYX09NV+SDao7iWxJYQ+4mw
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr5220450a91.48.1797279363750;
        Mon, 14 Dec 2026 12:16:03 -0800 (PST)
X-Received: by 2002:a17:90b:5247:b0:3b3:cae0:2b68 with SMTP id 98e67ed59e1d1-3b8ea02f518mr5220429a91.48.1797279363246;
        Mon, 14 Dec 2026 12:16:03 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b47d937sm1547173a91.0.2026.12.14.12.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:16:02 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v4 6/7] drm/prime: drm_gem_prime_handle_to_dmabuf() cleanup
Date: Mon, 14 Dec 2026 12:15:41 -0800
Message-ID: <20261214201546.1569466-7-robin.clark@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX6vNe659M7gAa
 81zUvn0BC8RiiUd+DZR8rqMAX6/YCPu4YYcQyHvm5x11McVkvyGCdJETKmgt8rH8gS3f++WEAjM
 hiL6GUyR/ppyeA/iKjhTukiTjSFy5yc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA4MCBTYWx0ZWRfX8JlqyBzxo/4I
 5MpvAI2iTf/GqGzDn28yPCj7v1DBGtGyQSDtUjP5lSZVopyTNKbv05lbNpFGBEfUy93eiaQspOF
 w5Vt56iDLleDAMhg4v66x/reVsvaGd6bmzDKGxQc0eyTt19cw+kPO65l233zNIZ78+V7f0QuYvk
 ud02ZVz2XUYBqnhGxcipNvlBZw6egCqoXNNDIr7sZd8f8T28cDlndCzt4GOmIbxYKINrc48ayTH
 QvQsbP5lACd7RUFNR8k5ZIDri9nc/JH9QlYuIHdRe8noKkzsyN0XIvrkkF4KyUCyK8ymeNwOJgY
 qzSagWVpgb3y/yWsjjAVBZsuLbF/MVaLc+2mqZp3vvLCq10SHgsKXABGZow4gKYY0GRZOJHvZ6N
 JwBk/V9f4ceh5lso5lsOddc3NF8kG3rtfx45Qn0JFJC6gXbC9Dzw3f4PsJbzUYQvLDHlAHQ74Hd
 QIojZWdOttQ4J7AyGiw==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b204e84 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=KbIsStE-7a70ekOKkbMA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: _sK8XyIITkwtpM0p9hxsX_PtsWrhbfFy
X-Proofpoint-GUID: _sK8XyIITkwtpM0p9hxsX_PtsWrhbfFy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140080

Use cleanup helpers to simplify error paths.

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 56 +++++++++++++------------------------
 1 file changed, 20 insertions(+), 36 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index c1b7b0621807..aee587c78ce2 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -432,47 +432,37 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 			       struct drm_file *file_priv, uint32_t handle,
 			       uint32_t flags)
 {
-	struct drm_gem_object *obj;
 	int ret = 0;
-	struct dma_buf *dmabuf;
 
-	mutex_lock(&file_priv->prime.lock);
-	obj = drm_gem_object_lookup(file_priv, handle);
-	if (!obj)  {
-		dmabuf = ERR_PTR(-ENOENT);
-		goto out_unlock;
-	}
+	guard(mutex)(&file_priv->prime.lock);
+
+	struct drm_gem_object *obj __free(drm_gem_put) =
+		 drm_gem_object_lookup(file_priv, handle);
+	if (!obj)
+		return ERR_PTR(-ENOENT);
 
-	dmabuf = drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
+	struct dma_buf *dmabuf __free(dma_buf) =
+		drm_prime_lookup_buf_by_handle(&file_priv->prime, handle);
 	if (dmabuf) {
 		get_dma_buf(dmabuf);
-		goto out;
+		return no_free_ptr(dmabuf);
 	}
 
-	mutex_lock(&dev->object_name_lock);
+	guard(mutex)(&dev->object_name_lock);
+
 	/* re-export the original imported object */
 	if (obj->import_attach) {
 		dmabuf = obj->import_attach->dmabuf;
 		get_dma_buf(dmabuf);
-		goto out_have_obj;
-	}
-
-	if (obj->dma_buf) {
+	} else if (obj->dma_buf) {
 		get_dma_buf(obj->dma_buf);
 		dmabuf = obj->dma_buf;
-		goto out_have_obj;
-	}
-
-	dmabuf = export_and_register_object(dev, obj, flags);
-	if (IS_ERR(dmabuf)) {
-		/* normally the created dma-buf takes ownership of the ref,
-		 * but if that fails then drop the ref
-		 */
-		mutex_unlock(&dev->object_name_lock);
-		goto out;
+	} else {
+		dmabuf = export_and_register_object(dev, obj, flags);
+		if (IS_ERR(dmabuf))
+			return dmabuf;
 	}
 
-out_have_obj:
 	/*
 	 * If we've exported this buffer then cheat and add it to the import list
 	 * so we get the correct handle back. We must do this under the
@@ -481,16 +471,10 @@ struct dma_buf *drm_gem_prime_handle_to_dmabuf(struct drm_device *dev,
 	 */
 	ret = drm_prime_add_buf_handle(&file_priv->prime,
 				       dmabuf, handle);
-	mutex_unlock(&dev->object_name_lock);
-	if (ret) {
-		dma_buf_put(dmabuf);
-		dmabuf = ERR_PTR(ret);
-	}
-out:
-	drm_gem_object_put(obj);
-out_unlock:
-	mutex_unlock(&file_priv->prime.lock);
-	return dmabuf;
+	if (ret)
+		return ERR_PTR(ret);
+
+	return no_free_ptr(dmabuf);
 }
 EXPORT_SYMBOL(drm_gem_prime_handle_to_dmabuf);
 
-- 
2.56.1

