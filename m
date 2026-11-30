Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059928;
	b=jg/MY94OR6ibhnJT23le3tvv9rTzT5uYN8i4xHFO9MfGzuAK71Dh+4lT17nsbOAmef9V
	 FM+Su0Sj63neiNKpSgq2NjEPzhjwuGjJSgdGnMXDVr3QaCK1XpO+eiGln5yD7CO332YkH
	 0nhhG5t2ilPMnlOz2xRpXNPRQczoBJEcYyIuLeWF6zxmgpJYmZudGbHvJVk3dnF7Z5jXL
	 KiGdr/1+WaTndPg8VDw7OdabAHtwJFL0J85XEjQAhpas6KedO87W9Ai/OpnHW3taPi4Hz
	 YHji5IfsIxNB9ymYQVCJxe9ipX38oF7rr2vb7MWLc/vW7eD74elUhyBBYBjMz5/A6Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
	b=TYpgOjiprOR6CgxAmZlNAX85lPqhOnVEYlyWfeaNvwIq77IVZJw1Jykd5dRjyVzxN8jH
	 3f44tyadKLuAENofulJEcsP25w/HOTJAhYAbLQGOn0NpUeHT5zVWFNZ8+aQp1ycBUxcyg
	 sk8xHpUEX5Ehe2R+nXgD8PtmM6PTG7cWRZeUG753LPmjmFaMPzKzJsFRieAfACKpCTFKD
	 8Geyrnj1981W/PG3D3RDiDIk/BIuIsmnqrSd+aGKrzZxAJW9VVJ2T5IX3GE3fZ0+XFs+x
	 1zV2uOeT1bRbCFBQKgian6hTxcOJho9fsB1WXMf6QI3n3NUl/0jw6z1d1RsSsE/BdUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifadFlEK;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAFF3606A680
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 17:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAFF3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifadFlEK
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5495d549924so112881201cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:32:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059927; x=1796664727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
        b=ifadFlEKIhD/OdOKj3yIeqsLg4gXzxQUDA61VeGtBgnKxur10TH2T5L33Qz7GUMSEi
         WWvm7OZ0BerZAgtP0l2qVuclyYEKCyYpIT/TZAakzoM4xSEWg1giEASWth/GeryHyj9J
         Ze8YnTCfuEd13iltEITdUqEo2fnuAyHaexq17nbn8s8ETx4IuRzvFFLbthpsC/e2cHgB
         c/gKSqeGfQ83R7Ry+Y5I+r9a9vzT6ZyFtGoxxLzqCU/uESiaGmvHU7p1H5O1LNhcEOQk
         kPo4Wh0T6Yyi4T0Nb1Jv/epoApD5XzIpzUPlTYkugPzsUhjqZnirVSCwRN3lpd0PWhAd
         6xfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059927; x=1796664727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0bkKz56uk8En1eADGCTjSRSfszu41MjeOpNAIm1Yglo=;
        b=NB2JqvtwqmkKw1bTb8gidu+3UG2QW2nwMt9EBWTjgymYDGo95KySKVNfroGGoUk0Zd
         oV0ALslgbmQN+IT+l928ikHDOG7ZwlLjCKLhqJw910BuqMKzxWCa9I1us/lgZGLiGoqw
         6JgPeFx7ffsd+Pv7L/VhWHduCiygur884YRD8ZQ4ljUfoHiqfe2fQ++P9hMDMla6wk/n
         IM+/43MMTrwL4q7x1Jy4l345rLEFkyOGziVv10fq6eFbvN2YcQH/4DvEbF1vOeROqsB9
         cH2Svh41rjowczq5HGxOh/WQBmWXgh1CstzOi4a7eOUTQuqmnwb2vYOHiDRW2oB2qp+A
         Z/cQ==
X-Forwarded-Encrypted: i=1; AL+hErF26ibLiuZI7vD4PzmYIF/lx5EOzJN64whG47rHDiYeuAqpipeVT6hWo9HQptcRTHA16aRCundB9vNRp3M4@vger.kernel.org
X-Gm-Message-State: APuU4Z+gY78spqBC/ImJ2MK715aZoVvA7ob3eNqZOQL98UMlAPUG+HAu
	VKP9SZnQB9mlV6BZYKxZugFRtMHOc3MNpdov9A6P5/OOFmlmesMbgm67
X-Gm-Gg: AZFdTZe+cC1W/+KNi+Csv9d0uq5Kp3eqE1AmJ0Lnn39wluNUm2jnnx/iNaE4r0tbv+0
	miMjxjpaQImbFZy2lP0NW2C7LdFpQUk4IO37snyGai5/Mi4/wahwd3U1BsNL0b5nQ5OD+p14VDA
	HFU3BtFzAAeA50pDL7zP8+xHlfaqGq8fHceoIdjD+B0fC+x4p6daJjHe16cvCihEQFyq0a5zJ/5
	wNtO9k8syhsG76rltNOY3GulTeCmbCWA7aF5r1ntrSoN5p5wXHAsndO6yKS6z6C6nINIg5czlQT
	cxIdT3qz38+O9xXHKLfj4eUzsKrouhCSx8o90FMUGWsWICbecm+RmFDVjCDYVRtzn/Lyub7Qy2T
	vv1yx52oZ3vz+rEqf4fJRDsSdtAY0RF1EbetW4wVITVNwvf51qqYl6plYDNIt5W2eyCe97shj6G
	HiR+TTNnaiavcV+YOQSjk/NhRX3Ye5RrbT3/d1oAjs7nVHPaotyvxhnPQ2kcqSyCIH+6S4QHxge
	MuH2cQ4yXyq9gPJAdYZXsaNzk0Hc1Ycwt4nJ2QeRjJ+mu5r7yEuKD8LJvCg92RwSb/g/bmk47Ci
	ByM6VKZF8WzBICe1u7nCGEDBt/6eU15jbOjWfz9xTvDl4yhDI5f8qXesRbSqKm7Nu572qnHYAF/
	ZpDlrDuY0O9jWQe9Zcj/shS8H9771O+l38+fHDjxvAnVupwd0Q6X/cxRxit86sdqhoB9UKqRDcg
	/3WOtZmmpDi8iJTCIFFMbBF6AyGMBAenhPJINBxZjbH/SR1tnstgYGHfKHkS5IeI2is2E5CEhme
	YU0xLwu4DVEsyY9hYT5bIaO7P+j5afwR1CgtWNoX9Ao
X-Received: by 2002:a05:6214:4e04:b0:920:fc07:1e4d with SMTP id 6a1803df08f44-92134b14149mr545645956d6.43.1796059926699;
        Mon, 30 Nov 2026 09:32:06 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:5f0:920a:34f6:405b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a2806dsm295897306d6.45.2026.11.30.09.32.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:32:06 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Akisaira <akisaira@outlook.com>,
	Vladyslav Tymoshchuk <tvlad744@gmail.com>,
	Val Packett <val@packett.cool>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Haitao Xu <haitao.xu@oss.qualcomm.com>
Subject: Re: [PATCH v2 0/8] drm/msm: Attach a driver to GMU
Date: Mon, 30 Nov 2026 12:32:04 -0500
Message-ID: <20261130173204.84077-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
References: <20261030-gmu-sync-state-fix-v2-0-89d3082d97af@oss.qualcomm.com>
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

Tested on an ASUS Zenbook A16 (Glymur, Adreno X2-90), backported to
7.3.6: the GMU binds, sync_state completes for its providers, vkcube
runs, the GPU runtime-suspends, and s2idle reaches full CX/DDR collapse.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)
