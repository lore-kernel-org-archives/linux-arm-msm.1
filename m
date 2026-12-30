Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798635029;
	b=RFjPTKuMosjeoW+FeWsbpKs0AkeSW01CDHxByEGTXb9yQWk0x851ecKvR7tbPvQlR/YB
	 MpPOAagPFmOdu8VxrFioGadIymQ3EUDZocY2HJ5Ybudh5pRONKOao0+wgkhGHN0K/9j6U
	 4ZojsFYqApHHi3+3ZsD0ABL4p2iOmCQds77hUCpM3gXvOiP1gIMCANpIx90LdcwbA7Mx3
	 G+WVUDmnkEPhUU3r8mNe8K2UZn58zRKxhJPdTyyiy0YB/ZeTQ4C7Jw4ytsP5l67v3KAhm
	 aRHUKlHuGZkLAOV4/45n0R+ISsdKZ0J84oSTRfO0jAHFTCq8QCrwXqgnJwl/UMYVdNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798635029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=5ON0T8NfGZoeu1Tb6fw49K8o2WbRLbhCtNLB+g9CpZc=;
	b=wLrJW86toD4HDYFdPBfBLRQeGBsQziBNeoxFDtFzBN61xVUyLxQK/Iqrb9fY3ZBi23lI
	 sMC/ZihuWlBqHcK/6UbeoujpWKbKkb6VetzExAgKKSSnMTIFWOKCbjNpJVkz4Eg7KAL5h
	 0ryeJJswYSc9Ww99Kd5/rBUyunEkdKQMKGJJ/hUjqIGe8Vfiz8DDQp1asa+MYqb7y91c2
	 xhGTkfzGn5scqjg+3KI6j+8kwh22iAOM92wkyyPmsOZm5HW1Gzi8sbLz8zub9lK1d4pNm
	 z+oIVjKMnWkks+tTEzA7wsbGm3ZpZNm0/zoqpyjVv17MD6VaA3LrAwrZ83b7WLKyrNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b="edXYJj/q";
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B663606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 12:50:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B663606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=edXYJj/q
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so4541615f8f.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 04:50:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1798635027; x=1799239827; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ON0T8NfGZoeu1Tb6fw49K8o2WbRLbhCtNLB+g9CpZc=;
        b=edXYJj/qa3G5Xy3SbYnlgb+iZVBMrMptNw7nf+XHsBet3HOlAi5RtAIMZIcN08ACmb
         cGQAgOFeRFK+JWpqGmEpqf1GgKoxZG4u4sJFs/ecthif55tKDRMcUXMIKGtPdP54DmZM
         sPy04YqSvzsvJSw1u7ddzwX6SZm+v6EZvlCrR3xpgSooBAoO25gnfBATIbTvJQ7MeF0+
         qHNcTc+ykwbkf9XDjuHaogHpOJJoz3VZu0p/m/cMExBMdkV0rG7rL6zgCloqpE7pShqQ
         hINogwI6YnSzVqab2gm9m5nDjjGE+FQhhFBuDolVgiWpwG7lQImfN54UAj9K8d+ouQb/
         FoRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798635027; x=1799239827;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ON0T8NfGZoeu1Tb6fw49K8o2WbRLbhCtNLB+g9CpZc=;
        b=yjEyyoSHWQR+8N2XFdf4vxXAgwDLgBHVnF4xpDkp6un2SgR+kKsdNvrckM0KG/pq13
         goCB8iSPTph+ZAfvr58Jg8geFgrZBkJjYaAvUSaHo/yGf/Hxd2OTvUoNC9pQL3s1X8DW
         g75DNC4OXeHLI4BHV8eXj3tq3iWlyDhk5O3hnJlO5R5jOh1gdaQ+oPN2poKSs/v4TFXe
         PclQuGkhxFo+O2B3C10gOTpVuJ1BVuYHzpjhIm7jSx60xIo/6zdqs531phXZDcvBgBB7
         Tes4FyTZJe4zObl9qYfrLe3CjNcW9Hz7tmZYBJjCk7DurmDbDJgYlbpZPF+5w4V2lN92
         H79Q==
X-Forwarded-Encrypted: i=1; AL+hErHmvR8cWzvx++LTicbYYxDIkinxFcV3XNg8bvbX/u/LBtN/eLWYzXlWVNfuhAtYlVXFfLSdr7hQc2OGF8Ti@vger.kernel.org
X-Gm-Message-State: AB4q+uHDY9Hl0onudzXnhLL4JqCO02KvqLOM08t238HGpRQl8qgXBb0x
	6R8VzRuUWJEGb2Mmzs8u5iYO/mO5mKQtWlJCinE/ftdabpoL9dCFm4pPbTUx1np0c9k=
X-Gm-Gg: AZFdTZfgyt4hicXv3ZUL3u6kvcbSh92qZvx9Y/aCnHW8MkJZkUjzwIimmtTN5wVEszr
	e2bTWLWIaD1OAY2SyMauj2sz/Day804RhiRzroH9cI2i/UYNvMQoBs2DfkukRbH4/gf+JPZnfZ/
	HsDYJCVi8m9u8SGUwMLzraNRssvPFzxZ1SAgalkBDhy8hmnRnxBiuRcah33aDXHJejbE3hVpnZz
	JDELHTQAkaDG/QIxEAG+BqxnRjzfPzCAiFvqcc2McfGhe0UN6HuRlpBQLBplht5j5vf+fp5dh1f
	UixK1rdXT6hGW/NFBt9gd9cmYR06NaJVtkoXOWAVpSnqhd/VKTjVZdgSOpJ7JfKv16PzVGe1Jvr
	YxtfmhCWxbsq8VmQcG8NR6KhlfNUZSvUxb+++vO8Ix7uouDxlRGDHLMRLTsG2RD+fFPoYsJTChL
	6xqivcmJ6IxuVP2nY98XgtzYCcATlkKPOFZAPGnB6pbdnEPapEF6dr3m4MnMcOD/H4yHVBVbsGe
	h7mOBOTWEMnS0rt8FCUJXvkZfDtPtyhEgxA9L8Kz2SD7sx3F/+oZguE/fr97qBxjq3xmBxdKFnn
	qDjQsgQqfiZMmgQip1oi9Wt6BUUasz6BTpW/kFc4
X-Received: by 2002:a05:600c:83c4:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdcf8a0addmr382386185e9.18.1798635027357;
        Wed, 30 Dec 2026 04:50:27 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdccbcc642sm541830495e9.0.2026.12.30.04.50.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:50:26 -0800 (PST)
Date: Wed, 30 Dec 2026 15:50:23 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Dmitry Baryshkov <lumag@kernel.org>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	=?iso-8859-1?Q?C=E9dric?= Bellegarde <cedric.bellegarde@adishatz.org>,
	Stephen Boyd <swboyd@chromium.org>, linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: [PATCH] drm/msm/dpu: don't dereference a NULL hw_intf in an error
 message
Message-ID: <azT-Dx4hLWl0yBEA@stanley.mountain>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

The DPU_ERROR_CMDENC() macro prints phys_enc->hw_intf->idx, but this
error path is for when ->hw_intf is NULL.  Use DPU_ERROR() instead.

dpu_encoder_setup_display() never creates a command mode encoder
without an INTF, so this can't happen at the moment, but if it did, the
error message would crash.

Fixes: edc8230af666 ("drm/msm/dpu: move INTF tearing checks to dpu_encoder_phys_cmd_init")
Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
index 45079ee59cf67..e5735c6298868 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_encoder_phys_cmd.c
@@ -762,7 +762,7 @@ struct dpu_encoder_phys *dpu_encoder_phys_cmd_init(struct drm_device *dev,
 	cmd_enc->stream_sel = 0;
 
 	if (!phys_enc->hw_intf) {
-		DPU_ERROR_CMDENC(cmd_enc, "no INTF provided\n");
+		DPU_ERROR("no INTF provided\n");
 		return ERR_PTR(-EINVAL);
 	}
 
-- 
2.55.0

