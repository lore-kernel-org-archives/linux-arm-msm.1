Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797072979;
	b=ke0V5SB90+q0F/8ql72q78vYmZRZIXrqQI54mbDK0jBAAWYQh8d0mKD4yccZQ/Ps7JF3
	 jsNeF6QGbwQxVsZNwSOrCoHL4Ta2ivKhSeSxpasX5xrb54gzOmnwHlxggGYL48CgefIrY
	 AD6P0+VAH1SZ9z7HT2XSK9gLWTDKBF8wHvMV3xoFlQwkVcwjKXHVY5fdAkwx87J3HeTLF
	 7QypOAO648l4xqc2qFxJVa3nbISKwW5MTcJCI+xQ+AKq8zUJzH7ulvkunE5mIx+z6/juZ
	 dh1uhY4HjzZqF0ie/nnjeRxLJ3UXHoIBGH9zbCdhBxsEQfJNNhxiBuuyOIDU3QPCJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
	b=s6YNw/tEy8CBvyOW4xDOXEMxyKQUgL+0ukTRdsS771Bl6wjS43M3k5hXxWOTv1gZnFP4
	 7P1ItSJTKHDyg3SK8t+ZzOdPWFq0LgubMy2win1GH/dNt7lDtfxFjRsaXe7rUIn3RKmX9
	 +FI35ZWEk6a+b+40+29u0ssRjIG1UgAC4sAD/VRbrmJCTrHDx4/2dRwct7ZHI11WlWcMH
	 p+tVHsmFz247Lbp4KFz6R4ZZqAyxch7CUrfJ6g4/rYhdkmW6X4y3bpimyZJZBwcZmP+eL
	 SmAteIWkYL0CexEh4x8qKQfp/oRZGApVWfx1VBG9sLHoRH3GhaKOpACvgyXz90x96GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3333D606A31D
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 10:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3333D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CRR4kVVo
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b546061d58so4095420c88.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 02:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797072978; x=1797677778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=CRR4kVVo/YsRHtzpj+DoI279IS+NShK09ybNWoJpxzoLtenpy6eKfcVkT8SY6hc89O
         IIh2wO/oZkfCTz1JaM4F83qgJQJ051wgocvYd3goDqNGbgj4glRFHoN0EuRb8mtR/CM1
         tKsTLX+RYVlNy7XPkPqS/CYHZO6NmwVmFWa7wtH+3f2A8pxJ9mvI7SJ8xhoLVjtB9ZEk
         zuPHGZZyxnP/3og0ULsgO7EnqGpmnzN0VSCm2/fPepq8ty751H0ukungPgb9wMCLTOC1
         z8Jq+alOySu4WG51j3kPZ+4b1OAjcaxEp7vhbjSMEzDE4EETzGxjUAQyT8/1+MuvPIZj
         J3lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797072978; x=1797677778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ujNCSRZm1dN+SvMs9HdjOtWnt41fA9wEm0CB22mxGs=;
        b=mKbvncx29dCtbOFv8swDpptI+TIwYIIsyrOMgjapwBnqtmSZNCIb0jYVzMrQQmWhXv
         1MOniLYHGqOS4IrtoboRRRLQK8I31Qtl+B9M1l7p46544Ou3vALjgmrHhGaSuTPQ3fbV
         5cuVA89V9qU8jrb4je3lBqCD28AA68ZKjuN8ToIPqgW08UwiScq9UvBFC3C/k2NOgNrZ
         nnN5HiLwhHj/5+APkk3l0v6ZzA61BSD0azQm+l6H88kQCKpzd6y7fnkrOAcb2ZITIcX9
         91vpForiwLKQhg2KbXhLOkr5013gRjmizgdbl8BAD4KKAbSKZoEN5pwxme0iqZUsY+Co
         IJ/A==
X-Forwarded-Encrypted: i=1; AL+hErGQyGCjB3+Mto+5PkLZoLQGx3XgpDqhiN8fzxD67B8t8lqf+pv8XcOXQpLM2+WqvZVqCX4YMjNcpUiPcb8b@vger.kernel.org
X-Gm-Message-State: APuU4Z/X44M8XW8ZW7lMFh139lxtuGbJgu4rlyhhhIjcBQ83CGknOSPJ
	LYH8qkYNTYVpu1oSWD8pNv1cqYRohVjb2QoNcVua/ohsoZO23Wa+9p0Wk1KR6aqI
X-Gm-Gg: AZFdTZd6PEb0r52qgtI75rB98u7wnPv1wNjDpOy+0X0+dxCzmXK3bSQfonb76PJzhqs
	jdJhod8fUfGWXT+wiSNMqbH7sWV9nV42clfzlaIk17dAsWgFl6kTpl6c35a1WwcgyabEmZJq1VX
	6Tn0Gkq+nxRDWJXYAes/VTFdR38oDvqOEDLGih6TyTVsTwpPqK5AVh4IK5F1ApmDAs8cQqBpCkC
	box3pkn0q0sJg0fNJoM8PbkZm8h+sBO+qFE/JYzRLD0eTtccPgQXlimoH+nwDS4VEiz3gmBWGia
	Fq32FeJU8NCCZ5Dg+aXq79p/K4mgA2UI6MxKRz+lr3pHjRfVXSAKesyMY5AR8dtBvA81gBM2OSV
	XxXQOU/l0eOTb1+mPescBKIQab3SaepLE7PRuWPFRkpfgC6iV0kTo/1vdpTF5/brtnvSCUh2pbX
	vbhIgt2Iob2Bcli+GcQ0K6rwZN8ygHhc3FGGvLZPlwzw4BGw/1X7bpheb7/+Ael6xwRGDENgsIF
	hs6/FpwRMZCQbdlaOnKaET40CT0gIibhmqV8ikH7x0kQ2Df5p1yQmBiWUTApDYSiRTv1FhE5+he
	3eFfUdN6JBthFxFxHslHR2tHBPbyKyQfdRJaG0xzR4pOzMXQGUU=
X-Received: by 2002:a05:7023:c9da:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b6250e57admr382052c88.3.1797072978272;
        Sat, 12 Dec 2026 02:56:18 -0800 (PST)
Received: from dell-xps ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622068077sm5591730c88.2.2026.12.12.02.56.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:56:17 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH] slimbus: qcom-ngd-ctrl: Fix potential DMA buffer leaks on teardown
Date: Sat, 12 Dec 2026 07:54:55 -0300
Message-ID: <20261212105538.1061143-1-fabricioakio@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
References: <20261118-324f82bd41-slimbus-qcom-0@mail.sdu.edu.cn>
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

On 2026-11-18 22:16 +0800, Guangshuo Li wrote:
> +		dma_free_coherent(ctrl->dev,
> +				  (QCOM_SLIM_NGD_DESC_NUM + 1) * SLIM_MSGQ_BUF_LEN,
> +				  ctrl->tx_base, ctrl->tx_phys_base);
> +		ctrl->tx_base = NULL;

This came up in the review of a driver that is not in mainline yet
[2], and I then ran it. The NULL dereference the Sashiko review of this
patch describes [1] happens at an ADSP crash during playback:

  1. qcom_slim_ngd_runtime_suspend() calls qcom_slim_ngd_exit_dma():
     tx_base is NULL while the controller is suspended.
  2. The ADSP goes down: qcom_slim_ngd_enable(ctrl, false) calls
     qcom_slim_qmi_exit(), then slim_unregister_controller().
  3. A device's remove() disables its stream, which sends a message.
  4. qcom_slim_ngd_runtime_resume() returns at !ctrl->qmi.handle, so
     the buffers are not allocated again.
  5. qcom_slim_ngd_tx_msg_get() returns tx_base + offset, and
     qcom_slim_ngd_xfer_msg() writes to it.

  Unable to handle kernel NULL pointer dereference at virtual address 00000000000000a0
  pc : qcom_slim_ngd_xfer_msg+0x290/0x5f8 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_xfer_msg_sync+0x68/0xf0 [slim_qcom_ngd_ctrl]
   qcom_slim_ngd_disable_stream+0x158/0x268 [slim_qcom_ngd_ctrl]
   slim_stream_disable+0x98/0x1bc [slimbus]
   madera_slim_stop+0x7c/0x208 [snd_soc_madera_slimbus]
   madera_slim_remove+0x84/0xdc [snd_soc_madera_slimbus]
   slim_device_remove+0x44/0x58 [slimbus]
   ...
   slim_unregister_controller+0x34/0x60 [slimbus]
   qcom_slim_ngd_ssr_pdr_notify+0xc4/0x124 [slim_qcom_ngd_ctrl]

Seen on a Motorola Moto X4 (SDM630), 7.3 with this patch applied. The
device driver in the trace is the one under review [2]. I can change it
to send nothing once the controller is down, but the two paths the
review of this patch gives do not depend on a device's remove().
Without this patch the same message fails with -EINVAL.

[1] https://lore.kernel.org/r/sashiko-outbox-221213@kernel.org
[2] https://lore.kernel.org/r/20261210-madera-slimbus-v2-0-dab7c9fbcab1@gmail.com

Thanks,
Fabricio
