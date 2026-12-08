Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.228.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755127;
	b=TW+ZeU9/M/L5AAtPki2dcfhLFuUU5EBVlwjFJ3evzL3V+BDODaAvE7G/tbFBfWryRDkS
	 LmY1YnN1rRUzCuK0gi3f6+Ds4iPBsRzyJEqP2TZvzjerHhrwa5JisFATTAop2fcriWkkB
	 GFzhQPftqDCHcGFCyUKF4hzjnPa3pxinYV6MWMhkzIUOBa5Q/QQW0AT71wHJ7oYhnqSOw
	 17Y98UXDI5jgA7yxP5JSv56p19rTjX0cGVpSigSVVGqhNBhdXTDXhW88UAncwdSww8Rfj
	 +G3luDU1adbVLraVkuYtzTs0tOnXkVw9G3nI+tOUIrQ2rb0mMPbjXgBchALfJMn+ECQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
	b=Mn71kVlXD0C75dSfNJTF/q3iPaCiM6WGRPRI4NpvJ/66+U7Y0rjFOZ6SMVhjUSR1vxbH
	 KWT1tM3fxWqT7CObzkCw1LC/7ib+gvHrku1hS8NnjA1kqGeOQCxl9nU+3TJU/6FbAaLYH
	 441xnBLOaVqrqxpUVztlq7ePMGU7cY+8u/ZpcMtLQVXRtLmiUrlpa3TnBlH13vmvgr3ak
	 i2k7z9DlDyoaisn5TwOoocG7QqFpBO2YXRrAhCns4z4H0Qv9QcsLvgtLzmN51dnvRbb+v
	 0HJ+gkNxFCHSeDXo9hWQtVsqfkbYcSe2wYCTp3t18sHl0jRRiMMqNTzGNakzC9u8tGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDsGVh7f;
	arc=none smtp.remote-ip=74.125.228.136
Received: from mail-ej2-f8.google.com (mail-ej2-f8.google.com [74.125.228.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24D43606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 18:38:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24D43606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDsGVh7f
Received: by mail-ej2-f8.google.com with SMTP id a640c23a62f3a-c5248dd785eso2143066b.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 10:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755125; x=1797359925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
        b=hDsGVh7fLl8eLITQUFuGHswmPgd6BnL43WJ/xAODIMJzm/blowa5MyntG/99MTnc9M
         D9kaiRhDnncWHoF+em6x2tGQbiaixPX8BZblYbYhSJ6TULZgwk4ON1zt6+ZliohmnsKC
         PULs2fwzStJBP6L1LTFkGnZ++9cLKor+jQGjFESm326gHmqqFfb7I2LKCIpfLNa1Hfmf
         9iOlsou/e1k4/q1xB7Q+K/099Eo9PXFIbVfnWBDc/uhnKbNGsw37DElqUCjntunT7NsK
         EKZ2n7gDDD4jgyjTCwC1WyxK+OauRCSH16Tz5FFusI7JIo2Sg23Yp5KEaK5CY0feq4xN
         eYOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755125; x=1797359925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rWiXt4P4h3ldIixR2EXntobnkCWxeMj0Ftd2ont09N0=;
        b=dFcvGBQpYgfbOv1sv8DPOeVvijfSOTtH7GIglXAzz55ZPGeXxvr4nLEFYf96LD3SA7
         dCNxAKaLieMbZw5KCB27m2ie83Jbg2Fd3G6WvglBiZxpyP+APg5DoJGifYHBh/GDNzgE
         d1/5siNdmCDGHrkbYEi7amgQEwfeWVJWeOcS3813oS/tlU36KZ6bZ9Ld/lxSpZ24M3Q6
         8o+loGqhao76lzt68FcRuNe+7YF2G4pIuvlaVeVlcs8RsbVUODvC80rCErZLwtUagLBn
         4MaUS02e1ArO17zyedNfGxkBt9dmfgrK1HoskGsI8W6obr/loYE2xCFOG0a8w6bfCAZG
         PDKg==
X-Forwarded-Encrypted: i=1; AL+hErG5axRf48DEMCkV+mPQ2XaPupkvUb/F+UG9WhQ8YfjdDSb1BGa5oyU/FqKBKkq19iiDZnrU5MoWGT4Mnjn1@vger.kernel.org
X-Gm-Message-State: APuU4Z8AGR5V8XPFDEJJocpmu7wzG7Wvw8xvA1ygtXDjYhrMePQJj8lr
	HU6FFpvKgZCfsS+qphezsiKwaiTEbsxSLk3iuh3m1dCVUKbZMS2u/Tt7
X-Gm-Gg: AZFdTZdeVyA8qbT+pYGHe7HXL9hvPjRnhl9GG79eKX7rrt2k0cGgl0WyJMBfuPNc/V+
	gjyQvvVRiExlYrkC5p7zlOdwHQZ/D6WQvTYwt4MFFS8AxjaYh9mRpoJrYaLR9rfir/UIYOfoNQ9
	qjIaZdUcLaZkVnxvbtS8Vp6UIKOuRG1jaYaxwtuZICqMHYmHDQ8lmxwXdA9EmZ5eqBOeIIbIFLE
	jTQHir6bQaguIfQ+z56hyKyoqVUaw7T3MhqHE0AcuZvr4S2z/Tiu/EKP7sy1+r2WbcbibLV24eL
	RjTzE9IY+6qyW8WvGEZc2i0sik8befCyDY2syNh6yuubzm7jxaSaWYlJH32sf0sRg4FcpbmnY3H
	/D2yujqdMyoysp7TZwAaiNwzhjTTrZE5Aa6ggkGvAjw+9Bhq4vqBvEPcsgJKRAM8b+i9uFVApou
	thguvVswxYkVxi8gM8M2tgTFTQ3ny6xs2S6CAC1Eb1mYCpd0rNua0HztUwIFnF+6NBJb/UlzBCj
	26nLbTM9QZOQzajdgg1uUh5KN9lmLKXtlX+w1HwTBzV/m//D4EtTIqozwwVVqaFc7Z96ny23X5y
	yvbf9ROSJiwoaj+LjaJWxFN99nuE3Z+ah6osJrLKOt9sb9w9iq3ikNjrqDctgcyJkMFPXdAeEvE
	ioe7gu0A9To0rfAJFi6eCGb79IQ==
X-Received: by 2002:a17:906:b791:b0:c55:7e1e:c956 with SMTP id a640c23a62f3a-c559648d196mr21700266b.23.1796755125195;
        Tue, 08 Dec 2026 10:38:45 -0800 (PST)
Received: from zhongyuan-p1.home (2a02-a46e-9226-0-9e29-88a5-c0df-31d6.fixed6.kpn.net. [2a02:a46e:9226:0:9e29:88a5:c0df:31d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c51eb9sm1182866b.62.2026.12.08.10.38.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:38:44 -0800 (PST)
From: Zhongyuan Zhang <zhongyuan026@gmail.com>
To: xz.ca.cn@gmail.com
Cc: robin.clark@oss.qualcomm.com,
	lumag@kernel.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	airlied@gmail.com,
	simona@ffwll.ch,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/6] drm/msm/dpu: various dpu resource allocation/release mismatch fix
Date: Tue,  8 Dec 2026 19:36:45 +0100
Message-ID: <20261208183645.15030-1-zhongyuan026@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261026-msm-dpu-res-clean-v2-0-3d864435186e@gmail.com>
References: <20261026-msm-dpu-res-clean-v2-0-3d864435186e@gmail.com>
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

On Mon, Oct 26, 2026 at 05:25:41PM -0300, Xi Zhang wrote:
> This series fixes various resource de-allocation issues in DPU
> resource cleanup code. Aim is more reliable mode set, in particular
> when multiple displays/encoders are connected, to avoid blue screen
> or snowy dsc displays.

Hi Xi,

I hit the blue screen case on SM8550 too (Xiaomi 13 Ultra, out-of-tree
board support: command mode DSI panel with DSC on CTL_0/LM_0/LM_1, DP
over USB-C on CTL_1/LM_2/LM_3), and tested patches 1-4 and 6 on
next-20261207. I left out 5/6 because my tree already carries Beat
Liechti's "drm/msm: fix CTL/LM swap on color management changes" v2,
which touches the same check.

Reproducer: one compositor commit (KWin) that switches the panel off
and changes the DP mode, so DP moves onto CTL_0/LM_0/LM_1, then a
second one that switches the panel back on while changing the DP mode
again.

- Without the series: the monitor turns blue and every frame ends in a
  vblank timeout (29 to 47 after the first commit, 79 to 95 after the
  second, in two runs). Patches 1-8 of Dmitry's "drm/msm: fix SMMU
  fault dumps" v5 alone do not change that.
- With the series: no vblank timeouts and no DPU errors, both outputs
  show a picture. 10 DPMS off/on cycles of the panel afterwards: no
  errors, and the panel image is clean (no DSC corruption).

Tested-by: Zhongyuan Zhang <zhongyuan026@gmail.com> # SM8550 (Xiaomi 13 Ultra), DSI cmd + DSC, DP

Thanks,
Zhongyuan
