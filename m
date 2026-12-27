Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798367955;
	b=XKqlgpx4o969c0UwUg3ppRMiM7Y67F3SGRY6j0PRI2MNf+1OS8/itRGqY+xzle6vH03A
	 mcX63TBuOA4HBVmULgYxhBhI3dDVw9B+MEBtqNtsCE8GAr3D4E+PfJiZdad7bjyRzjkPf
	 jpeiyZRE/N1Lr75qwnpFzLHstvY017fQElR+/5o6b5mGqnvKtch43IRNffpDuPwLYonCz
	 PMS3CAmIpv3L958GmhuB7ZuaDNSzEk529vNU51lvXKy6sMQ06i65J3fByXe+GoqUP8LFb
	 aLyKiYAty78XudpbX0jKGtT+kCi5+RqksqB2jkBgzKaOnejMZ+jI3c1n3ojE61O+urg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798367955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Subject:
	 From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
	b=SQNJAKXTtWHbNLEgUeK4lO2TSg59Yql9X0N64csuSQ+ntklk9gbUmNE0z7ipJjdOMZ3c
	 SP6m7MTpE4BXFKMjzhC/k9XjiIrEu9X+MHsR5wcGLdpSJh4JKnwYPYYHdIaCfuA01j+Rr
	 DDW5ZImk+QA1RixWSEncK8S8hbC5TimvriLDHSF/ASbdKojT61gmBdFb+fX7bygQ679kK
	 49UAO/FZcMizaibcye5mVT5ZWXDJmntI3ifEZQ1KzdWC307le5idy3oDoFG5p3KMCGaDL
	 g/OWSDVVBAeuM57pCgfpNpO2BCgLF+R/FggsI0eqvGNUfvE7OUIjQicToKZFHwUiYhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCWqwi87;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF34606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 10:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCWqwi87
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2844500f8f.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 02:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798367954; x=1798972754; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
        b=VCWqwi872x7e7v/SJ5wPcIo2CkOEix/4MfbIHEaFNluSmX75pZE5RYSRMgBNflnGDt
         z4GacVAWCyMIJklQ3wsFuFmk6BSm9PgKoVpx8U5bQwwSnm1SRJTFPzsCaeuwSXhCsnFk
         4so2M/ycO5494rY4A2Q5W3OyjACczKRRBYO0/N+FzBDILt9DEiDKpf/3IzxJK0fNqASC
         WyUkeHunzjO+vgBjfMPww+7IjL0Xt7F5I5tc6A4i8z+NxCiRh1XHmio+Zm0GDIJfcine
         Lst0ZTl8icaLvMq6eHWMLTi9xWcLYXvAcbYspI1g6zIs18hJgy6CkoeadgNsmuKz4AZ4
         gzyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798367954; x=1798972754;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFAz+KaaGGtKWuObP+Te9KY3D0j8rJ1QwmkMz9KstzM=;
        b=jIu7zIYYiyZfNdZJKXjUh9zyNm5le45NQGiwO22U6pZObvWXL/fQ1Rh3cm+4p4Rv3J
         pwlHUh8fPfDBDq4Gds7DkiNqUunKjvzrbyNQnNklZ+OhUjl/gMh1LvfjBjwjMdn6OOLa
         syPhACq570VLssiQeyRM1lYoXu8AJ92qsFWRrnvypItA/iPJXvQi5S2ajTfaiJi3vH+W
         75HdTlcCLsRze71U02ccc22HpO7jthYwaaQ+7yNx9HM3obHrtixUpRyg31eWzb21Fe8K
         LKlH2nXHJiPHGaOPe5EyRxpUw3JGqFm5aY5vgrxJ4L08HJq1+HcC4GKMiYYVGEmZj83e
         EBgQ==
X-Gm-Message-State: AB4q+uGMH3X8uT9piV18zmaxtiTma0tyaar8+83o0PuNheY4SqKfSBvu
	wXI5CDwqRQTbWfPf8s/fuKG7oYvVEHquBncRZbFFyVNJ0Ibbg1ZynXzxgOGz/N6T
X-Gm-Gg: AZFdTZc37xBevstOT/yvmejJQxODGoBVjSthtEXj/AhvlkFEUxZRzprAR0XU8/fF3p+
	hd0RvXUWCyjm+gTgVi1wO0wvEYQRym2RT51A9N+dU+LEP0LvCxOB23VnUlFOVY2PKoQTCacYKyA
	Xb91XuLD5n3HUy9T7UYxjkZHMnNJO2vZcJd5RNTTdeQt8ej8lHGvQDCthsoNCuRglmMGC9VVMdX
	3fOa3/BsYJOGua4Xah9XofKtJLKQ+UM5FtInradn+B3Gvf/+KzRZWnS236EXyaSrCsV5zeKBhtm
	dPhtnrJy9x71WJu/dBwZmNQSJl+vYqlMx0pOwCeSmkCRR8YfW7KsyzJUi0VC+n/mF685POU6SRX
	qc3hTvJ+S/9sKcL6pjfeF0gGZx2J/bKSIwMZUpG0vjq8seIeXIUXzYKiGjXGcPHJYKE8O5lHlRi
	4W6Gg8Q52LIpRrvyGMqw65vM/I6OWB444tmPkbJxxY1xx6zjrLxdcyryq9YsQn4P5nstL4pPBEq
	VjwXlfwUggXRM6y+1e09Z67ic3iZ8Q1fgoOvAuOjVA2BnVAT1Mpf6DXyZV23ftfH6GKdrQ2KGj5
	Zfz1RSIKCbRIRPY52VQHknYHM8Ut3UAmMxJvrvAKWUg0/sy8bZg8PACqJVJdllZpPEqaLYgjDoM
	C952TRIGYV6rTRhHlCDYfJGc3mQrx9rbKU47ryA==
X-Received: by 2002:a05:6000:420a:b0:4f1:580e:4506 with SMTP id ffacd0b85a97d-4f1580e487fmr9185799f8f.20.1798367953548;
        Sun, 27 Dec 2026 02:39:13 -0800 (PST)
Received: from [192.168.1.11] (a109-51-194-97.cpe.netcabo.pt. [109.51.194.97])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm30930325f8f.55.2026.12.27.02.39.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:39:13 -0800 (PST)
Message-ID: <d34d0fa81a6214de8351ca947982111280a04d99.camel@gmail.com>
Subject: Re: [PATCH] remoteproc: qcom: Report a running remoteproc to new
 SSR notifiers
From: Vladlen Grachev <webholt@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, Bjorn
 Andersson <andersson@kernel.org>, Mathieu Poirier
 <mathieu.poirier@linaro.org>, Srinivas Kandagatla	 <srini@kernel.org>
Date: Sun, 27 Dec 2026 10:39:12 +0000
In-Reply-To: <sashiko-outbox-289246@kernel.org>
References: <20261226-op3t-ssr-replay-v1-1-7e0496107225@gmail.com>
	 <sashiko-outbox-289246@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.58.3 (3.58.3-2.fc43) 
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> [Severity: High]
> Can replaying QCOM_SSR_AFTER_POWERUP here cause qcom-ngd-ctrl to
enable the
> SLIMbus controller twice on PDR-enabled platforms?

I don't think so, but please correct me if I'm missing something.

As far as I can see, qcom_slim_ngd_up_worker() waits for ctrl->qmi_up
before it enables anything. This completion is signalled once when the
SLIMbus QMI service shows up, and reset when it goes away. So if the
work runs twice, the first run enables the controller, and the second
one just times out with "QMI wait timeout" and returns.

Also, if I read the code right, the driver can already get both events
today without this patch: when it probes before the ADSP starts, it
gets
QCOM_SSR_AFTER_POWERUP from SSR and SERVREG_SERVICE_STATE_UP from PDR.

I only have an MSM8996 device, which has no PDR for audio, so I could
not check this on SDM845.

> [Severity: Low]
> Does info->running stay true if the remoteproc crashes with
> rproc->recovery_disabled set?

Yes, it does. But in that case the notifiers that are already
registered don't get QCOM_SSR_BEFORE_SHUTDOWN either, so a new notifier
just sees the same state as the others. running is cleared once the
crashed remoteproc is stopped. I'm not sure it's worth handling
separately, but I can look into it if needed.
