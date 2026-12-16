Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458849;
	b=n5Riarqlvqk+bNf7iPE9OXq72wXvpM/YzQNTgDYpsGiexf1sR2vXLUX/eWqVxAu7dvdw
	 7IfsBRzq/CAf0Za8168WSEpZDJ/RuoJI5c/XopUB1mcMzl8Bt1Yb3OGfsMcGYV8Fn/ptG
	 0NycGKJy/uOsuJ0+hIwlYCpD9zSAWm/g73/Z2wMPc/i/DfFR8UhXnliFpqSHINFcExSjs
	 VqS0AnBh5R6hNW7Sgr5tULuuBRfeUH4FTzbgdYtLYsa6fdOj1nog3Kd7GyY/6kvz9Zd36
	 8JXxbWbuiuCNoOWmqBhn0Qb3d+z2yXY16Z7ox0mmB+hPesgMP+UNXTs/KyUYMoZaYRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
	b=kDY91DuPoLfcllkfrCL32pvmcsO7Acu2orf5gumSNT4KCA0aXnI8MgkcpexaYDg5kZTN
	 90rmUgTVj5bSV7w2UFRfWmUxJ9bjKTkFYjzW4bcQ0tZTXJk1wDL2AnYOed6O2K/f3CCJg
	 EOdjHlkhWQe3GWeVmy1VtNRe8SY1NPg1RmBHvj2NHRslxSwBLPlaePvyJ7psr8/JM5qXp
	 XkF1ZkdpSijcjZbcoLOHOB2o7gAel8SW5RqWV4s4pm1fnCHj7UyCetqQz8Gam8bvSUYOC
	 DcS9sSptI+Bw8MbZWF7bJwvUe1UH1ajQx/5jXgC6806ki5P5aJ/mCDF0NEtql8gitoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvV174QV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kc4yL26K;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0B460A382D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC0B460A382D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZvV174QV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kc4yL26K
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6hoV2596872
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=+GXWSawzVyh
	hK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=; b=ZvV174QVNjLG1SRSBaLGxTL0Y0z
	8qX5rIRecduhx9xfZ8rIxRCp54h7ioF9BfmbOKX10a9SfihdTGwZ6Vh8aPzgyDQa
	ZjmujSqVjR4Dun4S0t1XdUJ/AwvHHV9aPvCQ9/98KyNKWlVx16qX33CVi/xZiyow
	SwEkUnRYkzDdK2YYNXuJCKbuzoSECAwX65JLoXJQeeSuT9Qh5/CyRwYO+Y0qtj0T
	UdwHwlSLtnWmQZVQpfQIPAyJWN3opKha28SeVqAbnLcHoVquNCuDFtxwEAbLgoSj
	7eqVDxB3XMDnCqqT3aU2HjMt6V/TGdupfJb9nfLtSN3IH4C+XtCPx0Kx4mw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72qbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 22:07:27 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so23812a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 14:07:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797458846; x=1798063646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
        b=kc4yL26KfLGbVwac9ufS7IvLOTI7hpy0q0aUCM6s+ovsuKj2yG4Nnf8Gb486WwobmR
         /1q6/3UO947evvS1DtMnmFa0sWPr1bSik7jcPho/slt/OmrFACBFY0w2/3O1jH6Vloy3
         1heYPl1T9GZV74cyeoNdRrV6dGcsyiY7tKzhcgSfMLPiiw0yM2QH9959bE6NQKRBbeXD
         /T+15O1HR/cKL7ioifUvO7mHc3Rr6hbS2Ge0hW+b8hKndIRBX724oZ7iIcpSYXfm0Rqv
         Lr4XzbJgNWZlrTk0uhyjInl7s1drrz5Xe/IhAtjyGkdG4i1ABtetfvF7TFNXR7llmhMm
         0i3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797458846; x=1798063646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+GXWSawzVyhhK13Yd6Ci6j8axIrBP9C3xtiTTOWHuL0=;
        b=qW5gfr5gIz7vbp4iS04n8CLFa74pLN4u5cSw6R0EU0zvSKer33QAnQ4sosqhC9a9uX
         lscbNvU82Z+zKdDfreyg8tlxQFgjQCrdTWVytw4fkwEokRf7p/oJ6VhkzzszgG2kkOvW
         jUsiiDPSuHuMPltY889dcItrgPevjxPdxUX2ZIHXKyi0Fu+1o0ybtq2dveAWdcfdMftx
         /soAx0sZ9i8zIfY5Woyb+2XgJT1H3R+kk5UXCvexfgaO5sxwCOo7NMYVxIWm0rkP1GdI
         GbGJX1FhG+AIl2JbjJIcyOcp0Gfjn7UuOdsYadpUjq7XZhmAxajf/2SFMLHuefS8KYLn
         Ac3Q==
X-Forwarded-Encrypted: i=1; AL+hErE34e1zsTjcEhFplLKrg8W+y2onTD5Yhu4H1Zl17j+C7szJABXdi/MZneTABXLnZjnKjCA6KahFvQQerNG/@vger.kernel.org
X-Gm-Message-State: AB4q+uE6yyDU///jw0HkLnauFJ0z6lwARsBKpMuSOAqfNNUuBrvsv5VR
	X95NODbgVFBJLEw/b+XMgOmmwxy0ZHVlfZYvFkdwr6grvBVfwyMu34ChgvdHTSmWmzgtYXuNpde
	onGL5iX69+rZpDtSexVYQEi3dkKQyCMBIAq+vGFm78BRC8B8oun/7XbEAFS179Y1SaINR
X-Gm-Gg: AZFdTZfVe2jpuL4i3E7zVonhcTiCdx3WNvA5sFhMWL9swIHtF+ciza2ERI/Xj2rtuuW
	o4TDLtul8azoKutZoDzldNsoX9SF5vbshUuAPoYgm6orMj3K7uRasZeU9aOLHvscNi31G0WYFiK
	Uz1IEBIPRU8CERwZ6nQ5/oL0i5OI12rfXqoHiGuXu/V5w6kbKQOrYK0KF64QhoQDdUwjo33jpGi
	d+NjOEISfHPBwgwgmIqJ86FC5Cef6MsOCJxhePRFoxqaCC0o5DPDrWGfdJATAV6HneufseLwniC
	fq3xSb5przbO3RKAWuiCC/gwDgaXOG8TIUr0I9piwSYBaQ5MroVYLcMl1eqAGrnp4N+4GZ+Jh8Y
	ijNMr9q7K+9BYv7/UmMRHWXKXijVZIEQKtKs6ar0O1qekQc+Lplrmkb3jKBcaKMLS0EFD6+iH/4
	6VVblOSvUgVNa6VPrVeIXBy+D0hIQYTA6FqTtRsO1F8DHBdsEqvfDlhFU97ew/lFb0VbBTwF4=
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b969f4c598mr160926a91.8.1797458846435;
        Wed, 16 Dec 2026 14:07:26 -0800 (PST)
X-Received: by 2002:a17:90b:4acc:b0:3a4:ca46:840f with SMTP id 98e67ed59e1d1-3b969f4c598mr160896a91.8.1797458845928;
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
Received: from localhost (c-67-168-198-145.hsd1.or.comcast.net. [67.168.198.145])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm14814010a91.9.2026.12.16.14.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 14:07:25 -0800 (PST)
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
Subject: [PATCH v5 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
Date: Wed, 16 Dec 2026 14:06:57 -0800
Message-ID: <20261216220702.836602-8-robin.clark@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX12/c5SIbCAy0
 MtLxj6WTRKnGPWVdmR3ut/MfUSUe/wUWYclBNHx+PGk129eBbhNUAEWnXJ4Tw3tKi9blve4rC2b
 asZj2J8r5hym/ZWtE26XpWIGZmVQs7U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfXz//cwcp3kW9G
 4V9WkFYfMJxPIE0jkqY3L8B/pUYo3t1XEGq8hf6pg4pge/99Q9m7WJSojzEjZf5YOLTFZvtmCc9
 jXLIX3K27OCADuP1U3e2upodjlWPw/rJvpaqpv/dNh6YfcRGNNZ1laqYLdPpoZywBIZf6RmUrzb
 YnxigDdppCD/S0ZreEIoJ7qecR0d04d3/GjbuXR5GM1ZbrxFTIAZ/qpp5Un27uIdulacOBoJ3c/
 zMcJDA0SIvRFEfeZFOhFoh8PANTfNnn4rtDgxT+6i0wdeYENuix+DWBLYvmBQtWAE6/ISv0Kwzq
 YUSp4lR4jeeVrXKHlYSRQMJlJ9nve04/cMpe3dSDv5NuKZClrypRTHaGu6hduPUqb69tP86ivga
 BUDdvkngc0TQXnCcTV+z8uIf8E86IxZxrw6XQisJZ32EOehA9gyBtUy4ePHqa9BKUs4COSJnDd3
 aXBHgxFtUELgNsg+gQg==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b230b9f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=6Rn/7xRx7Ub4NEhlm8k1cw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=roOb9jhiJ3nmYeW1JFAA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: 3SLAJi8mZuHIfV-EGrFusBEbNwo1cioA
X-Proofpoint-GUID: 3SLAJi8mZuHIfV-EGrFusBEbNwo1cioA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088

Re-work drm_gem_prime_fd_to_handle() to utilize cleanup helpers.  Part
of the function is split out into a helper called under scoped_guard of
the prime.lock to keep things tidy.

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

