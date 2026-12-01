Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158623;
	b=e+T3IeyybvTXIDNQDIpAIrC0p0oxsmaXS/u4sMCZspzMhP+lUKjJekAbEvIOZ94NEz5k
	 zF2Xs7saMrph/r+GFgNDvmbedq8OhLWo+r1K3OW+CPo69M1Cy3xQSu624ziicw8s76Sm2
	 HDtKY2naNse+aTUG5r7iex3DswwdsTaOs+npJ3UGwCbWuFPdHxidBoFgWmYy9T1JmgvV+
	 DRiaqxnIJPnAFZu5SbVOhcWgvX/7vZVYZk1ZcC6ekbrhHC/DQUmw0wHTxU7I7/1BpxblI
	 UeU0xcTU74DYjpSirl10lcZThBJ0Xg2u8+FgNDuUaLvGF9AmUjDrFGe51VI0dwAhbSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
	b=EZ3okOeZwGE/zvbVsA84foP8B8Qw1fZExJ46k5R/wlsglnwBnuascrLMY+1+GVHVtaPD
	 bfCBQbH00L9h3A5gywAk6UeEbhLBHkFT1JDqbT8VEIECir7Q7ewZlUqNrAGEaUtGOlN6S
	 6JX/6u6OoL4mxGN/E+xjfbDcrNxZ9ULwkf/EoLu4hY9C9mYP1mbIrDpj2mObchUHD10xs
	 GV2hmNyz3v3kPgASNUaz7ke57BrK9TtJ+YF/1D5Nca8KzjFBnw9wI+CjKV6GT/FSrYN44
	 E9MeEl54fuV8zpiJdlvIeI8IHO4P4frKxdA53GWajuunV50RB7wEPrqv+EN/ri9jWbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3krEvu;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5D0606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 20:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD5D0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yk3krEvu
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso6434709eec.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:57:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796158622; x=1796763422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
        b=Yk3krEvum1LIEVeLVzVksE/JvlK7OCJ2mqhtEe2uHVnJwE4jOuRWRW673C3UgpDcDs
         hb9/Pdwzwun0VPKy2Y4s/bjfJqHHxFMIqwaRjGDTu7+YJSFCw7IUCCn3v8lmy2hI9C5b
         UP0bSQsFsZ8gPq4yMDO/ireUI7U657LQDDpxzn4YiRuZU6eRTZLlaXyTMe3QhjJslE/n
         HR4tQK06ZhcZx9QXNTfkddEFXWp4Tbb6bB8sNoZ+gkp9ndfFN3fmBknGwS5q+k2GyMgM
         2YiQd1CZ2un9AQcMLuFjtP+IkZzwaSZ3YisJ5ivIo3Cs6TXlo4vR4YpTOO047C2ndwZP
         ASQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158622; x=1796763422;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FqdkZfMjHFE6WfQ3oiIgxbdO9LqG5jnK0aq6/+F9Qxs=;
        b=1wI43hx5ZKm7M76IxrA6t5knPBvpGINnCeW+AiQ9vq8zj9q73VOTXpA2B4a5AY6MNL
         Lf1QfHpUaI6sVLN1+M4EKhFLrPsCm145HabyH+6djWwvYmqXQ5D9IFFKGrBFulL/uBU+
         DByQUPfR5344g9L2UhIv32q0STmQv+i5Yv7ehSdkXX/h8zF1pvsO/NviCQGbOhksWr6/
         Hp00ob0/GEvg91kA0GwRZBOfWJItqno8AdexNzaGEHeapkA1ge/ZVj+kurdSTAu4tWgJ
         jwipL/cddRfpviKh/vws5aiaVi+D41x49B5DviJaTeGfj0VsfJeKPo/9tTB+xsrOEvk7
         lDGg==
X-Forwarded-Encrypted: i=1; AL+hErFhTikO1qJdK+/0AtizbWAIufrsygrTO8OL1nCDtwwGm9GCELrVacJ4YoeTGQ6B9riRWzUgXsjxT6BYeP3B@vger.kernel.org
X-Gm-Message-State: APuU4Z90GVfzQXaNKHU4MgTuNOwUZg460PrHmfmfoRo1UZHvyhm2knS+
	XQgpAMy/LeBBsqkfChOIxAmMgecXvxep0UU6QWLJozhvTS5/yiwPKTOZ
X-Gm-Gg: AZFdTZe10HULXyN9BEcsbPbfvyPl+1suYelAr8b+odk0UE8R9w1r8HQDRLR23Pxizfz
	ECKZCDgPsGJ0mIPA5bLpq2KG0t+VCitaHSVKkcosGTgPKwQ4/sBrPu1Xu+WF2643WMuErRIc1Ie
	qiEZuBZVdlr22kTc8Y608kz97HlpRQ7lKyz9cM3HQN1o4dAsk7xfNdnOG8yc2salOMt5/lC08Mu
	SSnrjo/DvKBAyZPQGDs/hPLdsvlMXyaU0esDVK7VcF/ScfItZA1kxNtUZA8DXsbUYmlid7wZS1q
	Z4nTSTgnqDlsM4yVLYmzzue4ng2oKr+ZlgtBUXevbYdY14gPlX8BHZHb8tXjuc3jki9yi8+N1SM
	yG1r1EiMXZD0qKTfWM4Vkq54IxpJ9MlbXsDcYPZWXrwpY1AfdWeaBBxvTmw6okdnsXCDk0+MSvO
	qrZjwu2rCzddz1HNjW4iCUzzRxvpJUGEIDXBYdp6lSOqMom57OkNmwpe0jl8s46+TyUvpAopNhN
	SerkrU+GW/Dn9dfrq9p3GmIAsb3TewBpRlYFFnr7Z1hpFYjXWFC1ZlkNmYolwGFQzoInvV/VeRl
	5rTCJmkBJr16aX5S3gsBXPu7bjHSbsXAE7ShSXenzXWaaF+7VW89XPkc8maTgMlVm8agxprkC0z
	mDu6NzgyfRiXS4G7grR57visqzepfVn6mDEhaPRiklEE=
X-Received: by 2002:a05:7022:f509:b0:1b3:ad88:b9c5 with SMTP id a92af1059eb24-1b5568b7e07mr38739107c88.24.1796158621706;
        Tue, 01 Dec 2026 12:57:01 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567ff27bsm103208079c88.6.2026.12.01.12.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:57:01 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: vikash.garodia@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	mchehab@kernel.org,
	hverkuil@kernel.org,
	stefan.schmidt@linaro.org,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v3 0/3] media: iris: add missing packet size checks
Date: Tue,  1 Dec 2026 20:56:39 +0000
Message-ID: <20261201205642.32436-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

venus got two fixes in May 2025 for packets that the firmware sends
through the shared queues:

  49befc830daa ("media: venus: Add a check for packet size after reading from shared memory")
  06d6770ff0d8 ("media: venus: Fix OOB read due to missing payload bound check")

The iris gen1 code has the same logic and has neither of them.

Patch 1 rejects a packet size that is smaller than the size field itself.
Patch 2 makes sure that the size field of a packet did not change while
the packet was copied out of the shared queue. Patch 3 uses that size to
bound the walk over the properties of a sequence change event.

Changes in v3:
- Patch 3: end the walk at a property type that is not known instead of
  reading its payload as the next property type (Bryan)
- Pick up Reviewed-by tags
- Link to v2: https://lore.kernel.org/r/20261126212904.27207-1-dennylin0707@gmail.com

Changes in v2:
- Add patch 1. A packet size of 1 to 3 was accepted, so the check in
  patch 2 could compare bytes that were not copied (Konrad)
- Link to v1: https://lore.kernel.org/r/20261117204946.21359-1-dennylin0707@gmail.com

Hungyu Lin (3):
  media: iris: reject packets that are smaller than the size field
  media: iris: check the packet size after reading from shared memory
  media: iris: fix out-of-bounds read in gen1 sequence change event

 .../qcom/iris/iris_hfi_gen1_response.c        | 75 ++++++++++++++-----
 .../media/platform/qcom/iris/iris_hfi_queue.c |  4 +-
 2 files changed, 58 insertions(+), 21 deletions(-)


base-commit: 7475ea8b58616b33c04afb976cf0fbaad9dd63fb
-- 
2.43.0

