Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076827;
	b=Zk2NVkUgo51sI7u9loIKq67RmTK8KKyq72pKePZLiZAqYxbsZ8NwTkHN4pYGW8010CFX
	 6uocFBFNf3rMjS2EzTtbZ5k1dXIUsJnSEaBx0zyosQ0iqst+JPRwaVAaWgPwH7lU8rdHP
	 YfTp7+K6MgZFS5KwHGzVY8LWqgOmV0IJ8f0y2P1MeAnlQysNygdRpckkOhe41YwaC3/Cm
	 X2XGD9kgaaGfT5cjYhQZtQU80mdsqjNbHtLVK1rgRrpo1RWHH8iAgn1AhxbdTaqYZ3kRq
	 fGxRUGjDoFt2AdozE7sCqu4lHFfU+I2l1ZS1HhljpsYOCAhOteUCH0TRKmENWac+LFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
	b=TvDtwznJ93XEoRPld7Cm4z21o2HeQGKOoPVWJSjuwiizWB51WUa/mHTSAeokIqqMLmHV
	 fk4FG11bAXPYfKiHc3oJMRZe5I4rsW1p5gcPpY45pYMI8pBS5RwaeeKWWnK1UbIGOElzP
	 b7uEiyxcvabBmQ9B0nys3P6Oq7hX3BdCJdN/Q8nhLZ0KhLrxgZzQm8hn6aiFSbDvtswrb
	 ulHB1pBr6pD35dwwNql8TUMkckoMrVwn5KqySEMXoh/2MvEnN/4eeA7YNr2P7nEWpoTM/
	 rb1CkJAUPhDn5+rLnEj+zNNZoLMkS9hj7pAfAaG3w8oNBGLfxYkCo3jgSuD41QO5Flw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7E1606A333
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 01:47:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F7E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GNBd1uxi
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so22247615e9.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 17:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798076825; x=1798681625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=GNBd1uxijjmWfTRk+DKAhLPM7JBGnn4V1SU9i5iOQX5sokW7r/fwy6CNRr7vRA7yX3
         vEbVLFYJDnMRsTQWywe/c1qmw+Iv93O2WOvbdtI/IOhIzT8VqbNx8SIS/cnqvXGNjAd8
         oCp1zH9uxo1aXheJ523tSi/vALddNE9T20KODEp5CHkJwEvExNLSj46ONi9MbgtlkVV8
         oljDDkiO0iNUfFz9PCF9KK63FJqTQ25TgB9oOki7704X5nQc2ikhzURTTtSupFfMlTIh
         QyXsBozAGwqDXbMB5yQPCyKpaYlDCXZjTkOVBhWJYoBQF9YnHxk+yBQYe1BLzhTqaTo7
         bMKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798076825; x=1798681625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=glg8dSCcZxtc9YnosCBTS7ZfSmw0ZLLo5XaYzcQg1mI=;
        b=vephlHk5B7eVDe+HnF6qNPndzp0rInFB13WGzBfaxkhuTRKTUECYeKo4r5pPJFGQeK
         +FX1WX55LsHTXWSvdUh49kh5RI56iJgDP0Uq3rHkZAgqPSqBxZZ4kMdwIleyCxmPM10V
         O4BEdEu1oIe/ucFTNAFWk/1dVdxLrNYCfAcWPVXo9TN1lceNvjMrj2Hqz3pPPI+9ZO4W
         Bi6/+ocbqWZKQjAohCJFoMMTnKvS6E4MsY+KYl0GAfCNXX9Z6J2fiMSDZHnFENBKiAfK
         6Bp97n3mNy3kp92W362sfwp3lD4dft0Sy45GtGyLHGIvS4nutWfwo1arO00JafnFvaPE
         fXZg==
X-Forwarded-Encrypted: i=1; AL+hErGB36KHePrkJ12paN8+hRKkkPFCwwJmsosJS51Ty0NApS83Vuh7F9nPJzveWrI5IiVQ1OXdhstti41ah/Zi@vger.kernel.org
X-Gm-Message-State: AB4q+uEAfIauHJ8nmmBtkShW7ruQO4c9CpKUXWmYHqMv7wnnL/+/KCWR
	+p4eP1/d6qNyEOauJRl6VqnUs7YRMXGqT+X03qwHsjGto6MK7OjQHZBt
X-Gm-Gg: AZFdTZfgtBqhaAf6D0BnGLWi1BDXQ26CwtneGeSw21Ow7RO1BFVjC4RI1MlaHAyOmb7
	rjQD16YmIs1p3KDWF7IFBQjqWzVZLhwfzJQITqhC3NTudg/A8zMnFuvpya5XnH3O0mnJUWWp14p
	Teu5Xt08Ujbdz6w9o3pGiVReOZqZ6s+T+YvibwP6WiZMnjD3rFvqVRy3uI5ysPAF2PlzBRSpLnz
	/gx+X9MeJepNA8Nl86Tc3HTHYPzfFWGosG+Ohmd25R90g+iOQ6UiDDq6w1T2Rvb5uzQUVNfOgzY
	Rfqnk8Bm4tsfv27FWAO+2l7th5qHwCEkDmQbLjEzPA+W39K1TyYJlUaGZMg8HLhJnUkvZVPVGRf
	VWTwd8QHYK3qUq4ak6CjdnmH7a0YGPOOfhd71dfQOtnongRDuHHR5tQUJHgGX3tb9sb8kDLtT5B
	lckhXTtitRIU3MLJqdBfD9aSk6AkaxSOFDHx0vsnPt2ho2K/hQQFMr0iPhnawfsJhfzFOjjhrRH
	mxAYJzI9nIBx1lKxLzDet+n8vTHjBdkc/uDCQMTzjlB1F33mXtlONwltUtnXkf2lS1iAdIrIP0y
	23TyPzfy8GUOYn3ZFHpTTSR7pjMW+rlvyUPsQElY4Gmnn4YEZPXwFfOZn9yihd7OShRLCLLOMMJ
	AsCNPI6wNVT6XjkX0mO4=
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr108936325e9.35.1798076825292;
        Wed, 23 Dec 2026 17:47:05 -0800 (PST)
Received: from andrewsalko.domain.foss.kharkov.ua ([188.190.249.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm89217725e9.3.2026.12.23.17.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:47:04 -0800 (PST)
From: Vladyslav Tymoshchuk <tvlad744@gmail.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mingxuan Guo <gmx472@qq.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	linux-pm@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] usb: typec: ucsi: Do not run connector work during system suspend
Date: Thu, 24 Dec 2026 03:46:54 +0200
Message-ID: <20261224014654.14247-1-tvlad744@gmail.com>
X-Mailer: git-send-email 2.45.1.windows.1
In-Reply-To: <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
References: <cover.1798025836.git.tvlad744@gmail.com> <152a850e-33cd-460d-afef-8b2550ce7b28@molgen.mpg.de>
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

Hi Paul,

Thanks a lot for testing the series and sharing the QEMU mock setup. On
my tablet I could only run ucsi_suspend() from a debug hook, so it is
good to have confirmation that patch 1 is needed with a ucsi_acpi-like
suspend setup too.

I plan two small changes to patch 2 for v2 (after waiting a bit for any
other comments):

- Keep the cancel_work_sync(&ucsi->connector[i].work) loop in
  ucsi_suspend() and clear EVENT_PENDING when cancel_work_sync() returns
  true. That preserves your commit on kexec jump and /dev/snapshot
  restore (where workqueues are not frozen). It also avoids leaving a
  stale EVENT_PENDING across suspend while ucsi_resume_work() re-enables
  notifications before thaw. I reproduced that with a two-connector
  mock: a change on the second connector got dropped and was cleared by
  the first connector's ACK.

- Drop WQ_MEM_RECLAIM from con->wq (leaving only WQ_FREEZABLE) to avoid
  check_flush_dependency() warnings if partner work flushes a regular
  workqueue.

Your results are for v1, so could you run the tests again on v2? If they
pass, may I add your Tested-by?

I agree the canceled ucsi_init_work() case is best handled separately.
Do you want to send that fix?

Thanks,
Vladyslav
