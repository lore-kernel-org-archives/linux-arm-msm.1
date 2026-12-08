Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751205;
	b=LU9pOySDXkzj+3NMTya0BzbVi7J2WPQrLwyShSYuEk9FAnCmT3d+UGxhY8MNE5gqy8Mg
	 B0o8N0trvZ7ztWpSDJ6XTcD5Yn30ekvDG00v23FKn2jdxXkVVI0mLAHLfaDW6vN2IhDRM
	 +fE26URF6mLzlBIRdUIv6yCUtgXqX4XlsNbDI2mgnsgpK5wqYkmNzGUzSXqucHgfqYQCk
	 /zNk56thPdLtmue9Xtb1hv1sG8JMIRPFLM8DqEBA7A8NkiJyCW2xorYONAny1UDsIIfQy
	 Ow24vvQrZg5zXqcYPq5au7FCUixs4JRn3In2jicpX/nEHFef/O9L3XIxCe+l096sxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
	b=g9kum96rJUsphAVMIB4Y/YBN7BMPAvnkWxrw+aJJXNC7Y9/mebPWNlggJYk9GyVR+VcJ
	 UWDcW3PGqqmnFUvgP/m5N87CTap2w2kd6ZgoWj5xSmI7s0IGZv6EP1pviI4w4aUJ42TTm
	 /3FAICSEPLKpHPJ2Iu0ImiJpXakIQxrqqyv/Y+QMIZ4uTPyyMIRcF4kzzwH1xgx2YmkqD
	 bfFd+SUlG5AKxWZ0JaqegmzSC9lqLjssdKefHHZh4exrAItXTB/lkudkRoE+Bvjcf4F+3
	 w58waE/jWeIYr8ZOQsteMkF79ibqL50QSKqLqnRhpiuS7Rx4YIQ969l/tGHDAVqgVaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hx07ry8g;
	arc=none smtp.remote-ip=74.125.228.131
Received: from mail-ej2-f3.google.com (mail-ej2-f3.google.com [74.125.228.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E717B606A33B
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 17:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E717B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hx07ry8g
Received: by mail-ej2-f3.google.com with SMTP id a640c23a62f3a-c5270391b33so159553366b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:33:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751203; x=1797356003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
        b=Hx07ry8gJbdD20fXuVhe7SSZewvm0TpW+WSMSHVmY+5K4Vk92vpiUMOUfJlZbimG1x
         DqBlBKl7JQJjHZK9e83js/XUQr7tW9DyrxAONqUJ9Gij/PHaZhVkzysoBDQ+vqQt8UGs
         DT8Se3XYAeIelywgLu+4HTbSPa+N6i7APcEQkOMzUxyHYBdLX+xLH0HpED9Wc4tnO7gf
         RYdZo9/cWfkyjfMB6XL/d237Uh77DQnagKBYYM5csOe//NSO7xzFf22ven53ByJm1TIQ
         t4usqs5h9T7eEwDbAsbak3uYx3PdpflQTVH8m2pwhoOKzJt5DiQt/w5+5zUpbRhs6Vwm
         ikWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751203; x=1797356003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=snmgAm69KgBNn3Q/wSerWtgjpTIjnarY5eAdtBy6T/A=;
        b=oOecXBA0WV0QztOUeqor09Vo7T9OQT6RuN7to1jzFAkQh2YqFkiALkB/SEHTdFIoO3
         LdFKCE7sqDTg9fTGGdkMdedOLelcI2O/IKiOylCYP6oEoyXcHaXhtpDDe+rHiCG8G9Q/
         9nlsUgLoWfpj5DDW5W4j6hUYmo/JVBo8CmjmX8fQfANUyDchts+zW1iCIfVgFSPBPJ2U
         ZOeTVtilaaaUGLgfqwLIyfrKldnXaBj3cMF2SCJGPkJSo7EOQFo7ovfmbrUmUl3NDzsH
         QWXwJ359wOHMkZNC4ElrZoZamhpqfvTaPeIDfvwJuEf4aIizGjI795fi4GiT+YLKE1cC
         YkYw==
X-Forwarded-Encrypted: i=1; AL+hErGStKDkeCBGFJyaiWfcwqwWWbzvPZM8fIJwbCtnlTdH/mM/w7CSdNiUwFVgAYBeuYonZRUThsjK24Y1LWHT@vger.kernel.org
X-Gm-Message-State: APuU4Z+Gyv2Oa6OCo5tKeBztNvZ5aXXAHNRCK8F+TeFy6AWYDmMTB2OT
	wvnr7iq3YezAuFkcnGS48X4KYBMKCl9j9ONmOJb7RhqcyPbAqCCg0JG9p4NyOSgBhuw=
X-Gm-Gg: AZFdTZdKDs8WTZF6PuiqjpqOug+IgAj3GWl6m82UEuj0DyfgT/PFWSK1TiTfcFcpz15
	lP9FZ508G90f5ZUwo+Y0BG9jwbpqp7ryLKRjR71R8j4hoXDPVW3wv6DCgxbz6JDad8RwH0VvRhS
	gsVPSOGKn6DEtt1ldrCqpOzVcqU/gxJsyXp7tk8NFAW1nxWhSWSYGhG0Qm2/GZCTno4DqNVBbRI
	nOLwDjUYNng9XPL6E+lvxucYXaiDhPNSGHj1TsbIcgbegbTUNVu7bNAuxMtQBpqBVzEP7wz/Kf/
	H35rl0uLou74m9yR4iT6NUtVM8Txs0WMDqkeOGcoO0WCevjehogl9BfBZTo2YwAYIf0Ruxfca4T
	xJ7oE+/EH0DK6p8vT13hhAnL/MH3bpf59FTKtsmMEg328M/bPQVmbQOMDxtEWUCtriWAYxevm/M
	CF4ipI2nBjMd/D/5h8xxnuVognrJhH5ghwvg/qm4Bh2cArWGvKdxDcub+yzanc0/ISWaSak63Vb
	evHGTlIeh/2IHs0lZiw+s41vLGLDO/NfzNvp4SpD/Sn1KIqkUKMQlAJYIXuzbihEJEtqUgyotN9
	LvNS6EA7mDO8lks/dm+rbvwGJvuTewwTKzhUmKC3+dTRIVOIVRJ8A7NtDh7rJklw2pTKw28BGeE
	kb9MUi5G578iDlIwjQM6G157XoA==
X-Received: by 2002:a17:906:ef0b:b0:c51:e6ed:9e0c with SMTP id a640c23a62f3a-c5595f7b1b8mr24267866b.12.1796751203185;
        Tue, 08 Dec 2026 09:33:23 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55924f4586sm19293866b.19.2026.12.08.09.33.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:33:22 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: beat@softbase.tech
Cc: abhinav.kumar@linux.dev,
	airlied@gmail.com,
	dri-devel@lists.freedesktop.org,
	federico@izzo.pro,
	freedreno@lists.freedesktop.org,
	jesszhan0024@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	marijn.suijten@somainline.org,
	robin.clark@oss.qualcomm.com,
	sean@poorly.run,
	simona@ffwll.ch
Subject: Re: [PATCH v2 0/2] drm/msm: fix CTL/LM swap on color management changes
Date: Tue,  8 Dec 2026 18:33:08 +0100
Message-ID: <20261208173308.4150270-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261101122943.8155-1-beat@softbase.tech>
References: <20261101122943.8155-1-beat@softbase.tech>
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

On Sun, Nov 01, 2026 at 01:26:56PM +0100, Beat M. Liechti wrote:
> Closing the lid of an X1E laptop under GNOME with an external display
> attached moves the still active external CRTC to other CTL/LM blocks
> without a modeset, which ends in SMMU faults and a hung display
> pipeline.

Hi Beat,

I ran into the same bug on SM8550 (Xiaomi 13 Ultra, out-of-tree board
support: DSI command-mode panel with DSC, plus DP over USB-C) with
KWin 6.

On the first login after boot, the session's first commit disables
the DSI CRTC and sets GAMMA_LUT/CTM on the DP CRTC. DPU tracepoints
showed DP being reserved again on the freed LM0/LM1 and CTL0 (it was
on LM2/CTL1), with no encoder disable or enable. The hardware kept
scanning out through CTL1 from the login screen's framebuffer, which
had already been freed. The display SMMU then faulted at the refresh
rate and the monitor stayed black or showed garbage until the next
DP modeset.

With both patches applied on top of v7.4-rc6:

- first login after boot: 3 out of 3 good, no SMMU faults (6 out of
  6 bad without the series);
- switching the colour profile on both outputs, Night Light on and
  off, DP output off and on, and DPMS off and on 10 times: no faults
  and no rejected atomic commits.

I'm happy to run the same tests again on v3.

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DP

Thanks,
Zhongyuan
