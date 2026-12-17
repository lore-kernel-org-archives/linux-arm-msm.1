Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530415;
	b=2ogQdNMJUt8+wubiTAS0BUxIq2sxp2ErW862mE8a+gVnqsEPRW5PEfdG3IzuQLAC+wLV
	 DY17ixL36PyzdhkFOqBCMY4jcKUx/YpDBRdxdAxCr01AweKQICgUf69kbFVunkz58G3nV
	 j3hsGjh9nOamNPwtY/xAt/qIXYvftLIFgYdKd21o7E12uy8iYcIQIXVl3RXzEl+i3QIv2
	 Sc4kQLT6VMKSXYrp8vK/y5MX/McNZFSKMMakrX0mdBkNnu1sSmROuQJtMVjjgUIF7aiMm
	 CJKWtLh2nrVbapcCZlhQht+bATPidgSLuTFSKK7uBux2ZXzVvpPH0sySA96b2N0xeng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530415;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
	b=CM2aElgZz3SzWj1M99bdCpYdacEX63xqaiNTg/3dmblTcLl85vR7FsGaIvzQqGtrHkyG
	 2M/1hAtz8m0xcyE9ApYb+6vPPXqhJeP2yALU8m4wp9kD9+eLyby9E0gqU+JN/qhxyvnyd
	 GWbQcOJ60G4u3q6UYHAfzacjZcTZxswcLYi69HOB2GyW7LwTl8Nv/scbRtp0yTNrhEKJR
	 rPaKYzIm414ChFTjdI7T0flUsUUVQvhqNhWD2VdOUl1BRIms3Fh8Qdy0LM4PqYKtIZKAF
	 Rs8ufEdqmQWbOgqGzmctHUpxRfeJRgBBSx9P12jwkl9wfWSR4cPvQCGyTygXpHA4yjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfo63H9q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klylIC3d;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984D3606A6BE
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 984D3606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hfo63H9q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klylIC3d
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHH8SqK891007
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=xf9l09kqHmH
	GtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=; b=hfo63H9q6WIqsYAnRVxuN0KpSpY
	fuCMQsfmV6wfY23+yA/0hSxSJ2Sjb666OiUJOYEn2uIxScZcGZPSswPZK0GReoLK
	9UpxHl/gPJFAWYX4s8uOGyKtEmarDF3F7pmuFM0Stf+q8qvl06BRXoWhUPCmR/pQ
	ZId9krWalDTRHaXDf9cThVAXpI0yFfY4OibCjLhNWRzT98Hu4gts+3UKPMb14RpJ
	ibHOJVbbnJ8ofqx970TgoT5BAX/gFznphMyZKYnOxURJsLr8EgpycIbWco+GOa/S
	wV9H1bJeIMFZ8uglwwxWCcoNBHPcCdXcYH7lIWJRQFFBMVEH1uuwVBkMWsw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jme8s1s0t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 18:00:13 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so779995a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 10:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797530413; x=1798135213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
        b=klylIC3dRW/PyNc5voFZAS+Y0WyIVD6IswWgWpLrn+BgmMXMohqBA1hUDF3VPAcVC3
         LalA5j95GnQrdBCQp+t22z9n+R81Eifk8nqhlqNq6MdFxEAwpZibgz8pfhPKtDif43/w
         zWb5mdKWU9OOMORsu6Tu16jvzhDjPiITk2lnZoW49Ay6QDZ1Uz/uqBSZOu6nKZW2dAs6
         pqshyblIEF2nGK56B+NRxEYAovE8WGgrM9Lj2vHXSJUzirgpxGNyLoRrm96KdGrCCDcx
         Z11TQPhIJloiHdl2vVpzc1aoeErFzATQxbC+e7ykXpco5YFWc5IKokBqdGlLMz3i+NeH
         SLEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797530413; x=1798135213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xf9l09kqHmHGtqvA+Pokhb+zID4To6Qi+HlUp3U+XsA=;
        b=27kWSXsOUa72onMdPdJ3L+bY81Q9uvhYzoCQJA3lxTmbMeqXnli27E8Eu6eI6AAHnk
         dKuFbjG4JHcZBAqZD7+VtgOUsBMct4rh/LEfIDygH9FkbmyXRQl+DLuRmWEbCa/2J3bs
         pJvdLB7DxEY92qQyCbNLj2Q6Fxa2MCSZwFyIIMIpkrefrN3393rDl5x8Bd0RixTVpd2D
         07GMgJdyCFpyt0tePZlpQYINIgYFUDRIEY7hLy+QTX0xCh71mTlFn1C347dRFrI3ORp+
         vJrD3yV/XsAZbOEn2Edfo+4UisL4684ymfweC88RW73bbS6b7+MMpagFajBn3EnnifkV
         onjA==
X-Forwarded-Encrypted: i=1; AL+hErErNEJfUeCgSC1F5S1gI0R9P+cxcO7+FKxo/wTBIVZN/fig2LjBozTVDMHvIdRjbVuzIKLGcIjENXT/fozg@vger.kernel.org
X-Gm-Message-State: AB4q+uHBqfsggJX9Rkw8jtghuC/yiPksILybuoYIyW3SbsVsm+bmP8dJ
	gZhWEQkgmLTzRElLkk/jbp88GHWvYMbS/wTLF+2EQ0WRspZ69YHi3GHRldjVhuh6gTwcDUjDjCK
	fWLLiTEJrKaOcTySHK+149fzuCyj1r7AWsArMlxSMqQWwzsmk41K6ms1ItAZAnstY5FxR
X-Gm-Gg: AZFdTZeMSMbtzanYj9PtzmlQGiUOHj+NxOFmtOOjUfROUicL2TLDvuIWh9ZoaAKF1Q8
	oZY0bdMezPklYfxkUaTPL8YpQ/fl/jgwMkvyVmth+wS1uwgxVMxkhUQOC4ooGHnfMpCvZRscdFG
	Tldo36DGRWvXjmul22ZD/madnu+/8mbglh/aSd7mI8LQZx5rY2gUQxCfGprcAgyj/oj2wVdNbVU
	6XDFFHi8fCOBqFxJEaQdW/22uTRn+Pmd9JuDD3WKA3m9JnwPF9iVOe329iWadqZ6f451vn+eM8B
	pGmShzAV3/btUD7Oc6whFXXAi205uKMFhTGn4h/+E/rfsG9wYhbXvmQJR6zm+/ffCzfUuNDkg3H
	INxZ/zbtK8gUmsoGQFgbuDTosB0NFkzBXzMHAa+yeQzdHC26EtvcIm7QdfrQ/MzkRRF9lw9Ps9v
	tNh4tV7sdxV4YobUwQGJZ1i7C5vDvnxSVSfMBqkzr6RZs5AIQDS+KMwiREg8OyK8+++bKd+LY=
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id adf61e73a8af0-429eb19b168mr2725137637.78.1797530411578;
        Thu, 17 Dec 2026 10:00:11 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:41b:2405:ce55 with SMTP id adf61e73a8af0-429eb19b168mr2725088637.78.1797530410985;
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce403c9413csm317482a12.8.2026.12.17.10.00.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:00:10 -0800 (PST)
From: Rob Clark <robin.clark@oss.qualcomm.com>
To: dri-devel@lists.freedesktop.org
Cc: freedreno@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
        Daniel Almeida <daniel.almeida@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Philipp Stanner <phasta@kernel.org>,
        linux-kernel@vger.kernel.org (open list),
        linux-media@vger.kernel.org (open list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b),
        linaro-mm-sig@lists.linaro.org (moderated list:DMA BUFFER SHARING FRAMEWORK:Keyword:\bdma_(?:buf|fence|resv)\b)
Subject: [PATCH v6 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Thu, 17 Dec 2026 09:59:53 -0800
Message-ID: <20261217175957.31567-8-robin.clark@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: QZkbQ0zAyMFVlfP6CFBqr44mdG1DgSHX
X-Authority-Analysis: v=2.4 cv=abf0Dhot c=1 sm=1 tr=0 ts=6b24232d cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=0uYkMyxElRNnw2QMl1UA:9 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: QZkbQ0zAyMFVlfP6CFBqr44mdG1DgSHX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX4vE3e6vgoq+P
 dzzKwOY7xZq/3N/UM6bfts1ODeQ3jQH0nx1l+anitIaXv2TmxtAmvkU/EFJyH72FGUQna+nLWG3
 2xqWepJJL356FVbv+lqADb8X89UZHFGvUMR0s09bX8hJpK7n2AvaF5i4g94CpRwpvD/LbQHmUdl
 f1d9q8EnKYJPb0BYuIvEfUq9rEfOsAbWs/NFa5QiPkHyOttjlOpImiY2NMHGQ9k9XP5Yy5bQ+7a
 svUiap296SXIbN2X2UfrUt+nKEJOASPi5lNOrXK2ClWJ7QKx15qXGu5xfMGFFvO3/K4+hJJiH3G
 Bee4Xig79el2l02KymsshtGxZduTUZCfTeD94IQg7DC3kvd1JJLaAjE/GROvqL6XGOy0y8rVfpc
 V/EPmE7YWBqP5iF5HAQXpd78s+hgwaQd9ya/bzCBVJCduxWF7kTNqbtqyHZYr1syvZqQLjhZKzQ
 6DT4yP903YYoC5DgQMg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3MSBTYWx0ZWRfX0BBLSsBtBnYY
 aMW7woT94XL3Z4W3hCy9uTX3z5XXJmGTbjeWxAx10v18+BiDimU7pY7q1Bg5ed1enJLnt3fqhlU
 JVuBdp2E3ub17MGuTN55wM9MZ75zARI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 phishscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170071

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.

(The diff is smaller if you ignore whitespace, because of the extra
level of indentation scoped_guard() introduces.)

Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
---
 drivers/gpu/drm/drm_prime.c | 85 +++++++++++++++----------------------
 1 file changed, 35 insertions(+), 50 deletions(-)

diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
index 260ab3accc54..fdb846247eff 100644
--- a/drivers/gpu/drm/drm_prime.c
+++ b/drivers/gpu/drm/drm_prime.c
@@ -293,68 +293,53 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
 			       struct drm_file *file_priv, int prime_fd,
 			       uint32_t *handle)
 {
-	struct dma_buf *dma_buf;
-	struct drm_gem_object *obj;
 	int ret;
 
-	dma_buf = dma_buf_get(prime_fd);
+	struct dma_buf *dma_buf __free(dma_buf) = dma_buf_get(prime_fd);
 	if (IS_ERR(dma_buf))
 		return PTR_ERR(dma_buf);
 
-	mutex_lock(&file_priv->prime.lock);
-
-	ret = drm_prime_lookup_buf_handle(&file_priv->prime,
-			dma_buf, handle);
-	if (ret == 0)
-		goto out_put;
-
-	/* never seen this one, need to import */
-	mutex_lock(&dev->object_name_lock);
-	if (dev->driver->gem_prime_import)
-		obj = dev->driver->gem_prime_import(dev, dma_buf);
-	else
-		obj = drm_gem_prime_import(dev, dma_buf);
-	if (IS_ERR(obj)) {
-		ret = PTR_ERR(obj);
-		goto out_unlock;
-	}
+	scoped_guard(mutex, &file_priv->prime.lock) {
+		ret = drm_prime_lookup_buf_handle(&file_priv->prime,
+						  dma_buf, handle);
+		if (ret == 0)
+			return ret;
 
-	if (obj->dma_buf) {
-		WARN_ON(obj->dma_buf != dma_buf);
-	} else {
-		obj->dma_buf = dma_buf;
-		get_dma_buf(dma_buf);
-	}
+		/* never seen this one, need to import */
+		mutex_lock(&dev->object_name_lock);
 
-	/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
-	ret = drm_gem_handle_create_tail(file_priv, obj, handle);
-	drm_gem_object_put(obj);
-	if (ret)
-		goto out_put;
+		struct drm_gem_object *obj __free(drm_gem_put) = NULL;
+		if (dev->driver->gem_prime_import)
+			obj = dev->driver->gem_prime_import(dev, dma_buf);
+		else
+			obj = drm_gem_prime_import(dev, dma_buf);
+		if (IS_ERR(obj)) {
+			mutex_unlock(&dev->object_name_lock);
+			return PTR_ERR(obj);
+		}
 
-	ret = drm_prime_add_buf_handle(&file_priv->prime,
-			dma_buf, *handle);
-	mutex_unlock(&file_priv->prime.lock);
-	if (ret)
-		goto fail;
+		if (obj->dma_buf) {
+			WARN_ON(obj->dma_buf != dma_buf);
+		} else {
+			obj->dma_buf = dma_buf;
+			get_dma_buf(dma_buf);
+		}
 
-	dma_buf_put(dma_buf);
+		/* _handle_create_tail unconditionally unlocks dev->object_name_lock. */
+		ret = drm_gem_handle_create_tail(file_priv, obj, handle);
+		if (ret)
+			return ret;
 
-	return 0;
+		ret = drm_prime_add_buf_handle(&file_priv->prime, dma_buf, *handle);
+	}
 
-fail:
-	/* hmm, if driver attached, we are relying on the free-object path
-	 * to detach.. which seems ok..
-	 */
-	drm_gem_handle_delete(file_priv, *handle);
-	dma_buf_put(dma_buf);
-	return ret;
+	if (ret) {
+		/* hmm, if driver attached, we are relying on the free-object path
+		 * to detach.. which seems ok..
+		 */
+		drm_gem_handle_delete(file_priv, *handle);
+	}
 
-out_unlock:
-	mutex_unlock(&dev->object_name_lock);
-out_put:
-	mutex_unlock(&file_priv->prime.lock);
-	dma_buf_put(dma_buf);
 	return ret;
 }
 EXPORT_SYMBOL(drm_gem_prime_fd_to_handle);
-- 
2.56.1

