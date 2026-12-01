Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796157485;
	b=C9ceOh+MSIlCzcATwXHJRBi+4szan6zBThWlwh8W2II6795154WexUT3/y6hVGJ14p7A
	 H1c7UNkQRdlI/FH5S9Vv5jdQHLr15LGjNvWnxEDvKaCqSH1OlS2Qkx7dsghEo3/KgJlZF
	 2Q/l2G3FJuG/sYrS6HeGp81wOPi7SwP2aBDheMLBw3BteLdb5GqSpESO8dSxZMtcrQeOK
	 vRA8ZnROnVTumz2oLRkuImZULcQcUNTZYcVGDiqL1P5eBirLGQS8huG0n5wrPorVKPVI8
	 ZD7kx40bRvdYx7WZLXV20BU6Z00LbMz0wJeKs7A1sZ4T8s8NjPdbfD5P/bpYNOOdg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=njOI+aWXBpBepa4KookxEgMi2OVIrQUtjQiOB15OxVg=;
	b=0G59KqbN617nkTRr2vAg85nAya+90urfRarvyYn2XagMrDtpUEj1Jxf7tjKpee881p7l
	 Npz31qwUBrVNSr8mn3TGPC+c8DbXDuVcYQyn+kqcGTKoGMhB3mEcd8aCZdaNziQ2U/6zh
	 HcVQMnLewOdR6j174QIwXqKrQP/V1PEx7WiGRtAAC+yPGj+94yis91Ls+cLQ4Uqic4Chj
	 eQ8dFMdHqtpdGni9iP+muc3AaKQQqp+bWOdnuEVgkXqVRcnTLSn2WulE76vIPrCZN7whF
	 +1P8qsWb4gwOU5QgYD90Qz/jGgJAHnTthb0PRM2f+DaqlLs+p25S2FPfMjW8m/RzL/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="u/PseLg8";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2F6606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 20:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u/PseLg8
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so7329620b3a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 12:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157484; x=1796762284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=njOI+aWXBpBepa4KookxEgMi2OVIrQUtjQiOB15OxVg=;
        b=u/PseLg8MMpN8BeyAsKTStr0wpAAwNwgq0y760J9C2rK65hMWghOPDHjeSy1RR/TeC
         9LA+tsYGKD8+8AG/kKthQb5hENOQIi5ZubAduQQR1OkY7lOatSCJEejixvf15LXFR4yg
         pFvVuNO34OaK4TOUkv4jyoxl65+oH5kta1O7W/XVslIZosGmMgvJF4EdgGpv94iBvAJE
         BjPtr8xxnyPw4v+oDEdVwyPiOlRfEexpEB06MOMiR+7x2bTcnL+8OneJYmzq/fgt5q0G
         8nb+b4EJC74GzhuGPmkS0SC7YyxIJWi4OyGsjN7A3x1HLSNKx+EvAbnAPhoQ1+ib5znA
         nVCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157484; x=1796762284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=njOI+aWXBpBepa4KookxEgMi2OVIrQUtjQiOB15OxVg=;
        b=CbwNjPgoBW0ThSMA3zJz0HU1mnJ7snOOdZxVSaMMs6GgnpkP0awAm3TYjAfp//Xwin
         xTTDIvZc6OJk3es6JNP/828mrhc5iZya/UtUobkLipTW+2owivXHw/CCv1kYCePnUuwE
         2iah4rG1TWDWvir37BLlxp3IoBOoNBbWFxB9aZe2hJWwUIQiA/utXfjlmIO9IuGr81fp
         9pSEdCLmPNTO6K2KuEi53GraJKA6ylp+s+ZQ/b9tibm4SUTEbXPxUPDVuBGez6RC+Fnz
         zNxVghz6YgX1+9q0laEEdO+PGIyuLX9zQtzgzorjHhqqmljIH3w+kNqHW6OacV/MjyQm
         cYSQ==
X-Forwarded-Encrypted: i=1; AL+hErGZGoKAxQ9+6ljpfsnhuQujANrzWT/0BfsC11sFwqBoFMHFwU+pmD9aXHHbNJ6ryMvAr+8OnG/jCG6zBCTa@vger.kernel.org
X-Gm-Message-State: APuU4Z9MJ6cRk2KBDLMNcRVzr18G+T7e5Hvv56jkdZas1eGwDMvujTkw
	7JgarqAkd5eoNoVB1tASKY9DHMK8ZXADKXyXRQfhLACJYnJ39luh+GnC
X-Gm-Gg: AZFdTZebX+UWY5+dBNYNyMafVDmM6P+NEAXkdPjyAobKjJIObr34A1JpO1+VtgXxU34
	lxfjqw1WqKxhqs66LREbr6u2BSE91S4sF+s82AtAfB5USax9L/cTrwuKqbuePb7fp/CDJT9jb//
	ZUcMxSepe3L35Jcyo/l6ifALcJ3Oy9am/ddDyiBYviGXOJfJVJufg+BBCW6qqpjgVGegbLON4zr
	OUSwFCiU8G/9vGetTp+c8MNI406esXejArb/U2QErJSzCBc/TxWNoRmRR+wp1OLQQg87v9sbmvp
	Hw2/+59d2PVyE/61jDAjZYUeU1b9CziwOg6JMZUrLDKHXeR2JiPzyQwUexkniyFOZsYBpvoKWvn
	F33zD+jzi7EneggpOBANnSN+Q4VL039F3csFRw3LPy1J0fSvpIRJW4O4e3Hl7ewrogPnZLEi9tc
	B3T1eCdfbDNhWAiCiDw4HXIfBxqNlDmDCOOZkW+h2sqQcqXofAz33i6Reb4NM5Kcrokh6fXm/Uy
	W83wwjJDzTO+mXcq2OiThg1thl5MzFa71D0SpsERBrQePYkOLTm04YnrckK0J9FOGJfzlMA2KA4
	eNFqDM9BXX66GRJfq63E0p2fL4c9lw==
X-Received: by 2002:a05:6a00:b90:b0:8b6:ca80:1ade with SMTP id d2e1a72fcca58-8c7dea69446mr27836269b3a.48.1796157483401;
        Tue, 01 Dec 2026 12:38:03 -0800 (PST)
Received: from omarchy ([206.162.60.125])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c908a56acfsm19583169b3a.23.2026.12.01.12.38.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:38:03 -0800 (PST)
From: Kaylin Aurora <kaylinaurora93@gmail.com>
To: abel.vesa@oss.qualcomm.com
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: iris: Unload the firmware before hibernation
Date: Tue,  1 Dec 2026 11:37:54 -0900
Message-ID: <20261201203754.865719-1-kaylinaurora93@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261026-b4-media-iris-unload-firmware-hibernation-v1-1-c1af57ac16b1@oss.qualcomm.com>
References: <20261026-b4-media-iris-unload-firmware-hibernation-v1-1-c1af57ac16b1@oss.qualcomm.com>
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

On Mon, Oct 26, 2026 at 03:39PM +0200, Abel Vesa wrote:
> Make sure the image does not hold an initialized core. Unload the
> firmware before the image is created, and before the kernel that loads
> the image jumps into it, so that the next session loads it again.

Hi Abel,

I tested this on an ASUS Zenbook 14 UX3480QA (X1P42100), on v7.3.6
rather than your base; it applies there with a 4 line offset. The
firmware was loaded (a decode had run) before each sleep, and each
check decodes a short H.264 clip with h264_v4l2m2m and compares the
frames against a software decode.

Without the patch, every resume after a hibernation fails with
"failed to resume" until qcom_iris is reloaded. With it:

  - hibernation and restore: decode afterwards is bit-exact, no errors
  - hibernation with the decoder open: refused with "cannot hibernate
    while the device is open" (-EBUSY), and the decoder works afterwards
  - deep suspend: no change, decode afterwards is bit-exact

One problem though. With the patch, hibernation aborted after the
device freeze phase hangs the machine hard: black screen, keyboard
backlight off, only a forced power off recovers. Reproduced twice:

  # echo devices > /sys/power/pm_test
  # systemctl hibernate

The same sequence with the unpatched driver (firmware also loaded)
comes back after the 5 second wait as expected. Nothing reaches the
log after "PM: hibernation: hibernation entry", and this machine has no
pstore backend, so I don't know where it stops.

As far as I can tell, pm_test=devices only adds the 5 second wait to
the path a real failure takes: when a device fails .freeze after
iris_pm_freeze() has run, create_image() is skipped as well, and
devices go back through .restore without the late and noirq phases.
So I would expect a failed hibernation to hang the same way, though
perhaps less often given the shorter window.

I'm happy to test a v2 or a debug patch on this machine.

Testing done with the help of Claude Opus 5.5.

Kaylin Aurora
