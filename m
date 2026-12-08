Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755484;
	b=ZMMVFBXs4qwwWJeQHinrykgy6nZK1cKIygggneLEVvt9r7JkyJfwMCboCx5BQMYzE5Uu
	 iCzIQeB3pkY5GHUlz2frNkQ6X93pOT0Z5y3lx1mjS6u9aj1T0KiYrCY+d1mthfxYzgS2H
	 SLwSsqEVsHt1IAMIbLGGxaEdmRsQqpF4BP3FaJM/ZXOK1wbVsTSURbnQIVcX7XQpBNRDg
	 TFarOCqZw227rhlJimOg9bGN3WspLgWOuXurNLGokSEiQiaIJL2SUkR5cKLlk8Xm4qUY+
	 7GFzNQG7NCXdaDqtVjithe3STwCOp/ubYdp7xonThP7xsOi4ENTCZX3P3AyrIlKv1RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
	b=AQoHsbnaNawJwNwh1fBnXMvZPfKoHkEdtjqklSOVYh86+qAd+kJUD+ZNLNpopjPjhzUT
	 OZuPQ3Yr3za5iGds8ndM1qWInBAaqXGoVBZwcxZN7KVVa1h26TaZ/6IUXAgVpSaejatAf
	 IohIqOJRUYOrSC1TstEmjRkidqA99xFpvNg5oq+kvnq5qPc5T/n6hDU4F3+3AeGyRe/uf
	 1B54p7rWfu1sLdi7shzlZCBzPnS1DzvCAog+cFOMvC9vXCUowkD4GjkJFXo5DMagti40e
	 kR+7LmJsHbvP1PBrAvZbYeiObhGfZTen4/mX/xMj5dQwFierdGq6EOaQZWY8yJKCkiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMqbBeXP;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3925F606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:44:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3925F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMqbBeXP
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491971ac844so116870f8f.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755481; x=1797360281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
        b=VMqbBeXPLixj/6Op09dvY4mWroTI7Yg+EkOGF5E8m4uxHMGwlR6WGNNPNIDoLZPbUL
         GVdjExacOcvC64h9sOGWuZvL7wA8ejdeY2hDd320RTm5/BlCgpbrSmeKpPRQ8qEq5DOX
         Ngnr+IAuO0qVoqyj5zu7IlrLrgKor9kBcw6VZ61q9dY+iW3Mma86gPdtHHdQIyobwZiV
         ozU3mU9z5TSfqnhbmy6qDfLs2Fl5rAbdEBJ908pEI8dJ+uBeo+KI10jPfCIMY+JegZv6
         CGQwq9WH5qul/76jknUSe6AzW8lVK6GHNr1AwJqbrV9N/aCnOR0S7/5AreGuwu0QmeGu
         Vd8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755481; x=1797360281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S/VQqIqOndH9X924lnvOT+SlRKcC0c8YhhKa+5G9xO8=;
        b=z/x1EcgaL89MuNqKz/5gZfe/0wYRHnTlM/ewOZiIui5Z876fa4l1mom7VRaTnCZ3Os
         iq3WHmpiAOBAdhXp9cOnphQLkXyaZRpscxKaqpM6ZY7xYUJKN4QDxXTJfpXaaHAGtbBn
         Ezit/B1Kz8B7JKqimcvp4Edq3Mr2F0OZ5ZfPrcPK5Kw/f+nAbxBjOWPPJy4++uMe4kdc
         9jV4vZMhKsjT61okNox2QvfkTDu90MEsGnHZnzAHbKWdeep92Rr2SiOd49ahyTdNnpJv
         c+5iNbDoT1UvCzXFewDcHyv7Rw0xVEoXXXKqNWs6Ay0lcdJ1m4Q3AmLl2HoOy0YUM5GW
         jPPQ==
X-Forwarded-Encrypted: i=1; AL+hErFGhYTwsrkgiw8CV9rMU3mF7ljfIQKU8xYhwDkVdpcyI9Ws2oP6XdebrOsMQioXQcD+h/Vr50DwyDY0VD9F@vger.kernel.org
X-Gm-Message-State: AB4q+uGiMeENcS9tvr7zbwn9wYvBLuaMpG9mSJqXzS8b5PnwOacbTFfy
	L7WoDdYTh5GTTbUVezzEJbYxiXjva3EicAj8zSWsox0zfE7z9qFH5l13
X-Gm-Gg: AZFdTZekZpLr1MdKLjgw3YBqSZaORqg8oG3MhBUmy3QkxG2zAw5SSJ6I8yGH3hvMYtE
	MCU37tOBOfbKnr76j+i8YqEQnIXPtCqFkmeKeHukOS/p4HY0FxkKSiieX3/9H64j5h1wqjY9o5j
	g6BhS9BlbCbWNbfuX4vy4J395+cnyCkqqRSu9I7hJ5BKB69zOA816xTk82nEBucQWAiYmwzJC86
	1z5ixCgJEpjnXazHvgXqcyHys8Nm2AsoZt2qxXDo57Z6xEZq8RIMxqTBBVh4MZ9IQpLhOYFVbdw
	etx2M8vo9c6Mvle2ImvRm3LYwzZ2lPrx0tgdpHwgmUOZ0KbadIFxzKgtYeEdGd1wgduTCleTdCT
	p5I0ObvvQ9bO4Hzb3YO2XEJuxrTF/hQNNa7VZ33IsWKh3wWPPmzsh3sIlOvhs3vFD4HmU874/3X
	AXEGskNrBnvTsFKIo2QEKQmjE+4v50PMzXeU4GXDSe6dgTqaP6/rCChvux3tt49NpiQzNRukmhd
	0NK7TSV803ZByUXaFwKoz+qRrTDa0weMZCvGIIEuJw93qq9sGeNuGJ9V/plD+4IsqKnNyTPCzzc
	W7xboZQZsbgEyj9sOZv6Xh5Jt0Kg+1mCOecqHPGj3O2MEWun/+MHmbQT5u58xzlFkhCjToxCW2t
	dsNo00hy9bRVq/OEgCXhpECiHgET2wYeBIC8imCa8adElNPY95rK1SqrLu1wo2BlS
X-Received: by 2002:a5d:4147:0:b0:487:1ac0:32af with SMTP id ffacd0b85a97d-4e04a7350d1mr414957f8f.51.1796755481549;
        Tue, 08 Dec 2026 10:44:41 -0800 (PST)
Received: from hermes-agent.lan (233.red-83-61-65.dynamicip.rima-tde.net. [83.61.65.233])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0291f1608sm735348f8f.40.2026.12.08.10.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:44:41 -0800 (PST)
From: =?UTF-8?q?Ram=C3=B3n=20Jes=C3=BAs=20Miranda?= <ramonjesusmiranda@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
Subject: [PATCH 0/2] drm/msm: YUV plane colour encoding and self refresh entry delay
Date: Tue,  8 Dec 2026 18:44:36 +0000
Message-ID: <20261208184438.3580083-1-ramonjesusmiranda@gmail.com>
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

From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>

Two independent changes found while enabling video playback and
variable refresh on the eDP panel of a Surface Pro 11 (X1E80100).

Patch 1 adds the standard COLOR_ENCODING and COLOR_RANGE properties to
the DPU planes that support YUV formats. Compositors that check for them
before scanning out video now put BT.709 video directly on a plane with
the right matrix. The defaults keep the current BT.601 limited range
behaviour.

Patch 2 lengthens the self refresh entry delay on the PSR path from
about 90 ms to about half a second, so that a video player that misses a
frame no longer makes the panel bounce in and out of PSR.

Both were tested only on X1E80100 with an eDP panel and build without
warnings with W=1 on msm-next (arm64 cross build); they were not booted
on that tree, only on a 7.3.8 based kernel.

These patches were written with the help of an AI coding assistant
(Claude) working on the device; I reviewed the changes and the results.

Ramon Jesus Miranda (2):
  drm/msm/dpu: add COLOR_ENCODING and COLOR_RANGE plane properties
  drm/msm: keep the self refresh entry delay at around half a second

 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.c | 90 +++++++++++++++++++++
 drivers/gpu/drm/msm/disp/dpu1/dpu_hw_util.h |  6 ++
 drivers/gpu/drm/msm/disp/dpu1/dpu_plane.c   | 50 +++++++++---
 drivers/gpu/drm/msm/msm_atomic.c            | 40 +++++++++
 4 files changed, 177 insertions(+), 9 deletions(-)

-- 
2.43.0

