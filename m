Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797508750;
	b=GUZyURT6HN9CnQY9b9UCNNtHZx2nWWfAUytxg2CoNxt+wB0dsQmbX8ezC3TG+lCJVUTU
	 lEzSHBTd7B+U0IlmVqh0C6LDWH7+5cxcM44bL/uelMJcU2y+m3I4lkTh3y27nCCVYXbDI
	 KBlx+WrjgcqfBXurKw2iLlGhdadIYMGzRfpXNKImtPh3m5cY8DF24f8W3FlCLLblO3zKe
	 ay8mJdWuQ4FJv9MhMJcEnDgsbl1GCnFT9+MB8lNpsO5C5ifrLTLrzx+AnS6ZIfDtg8vsC
	 ZgScumyJBjvOlIeFGHtfKSf5sqwI1OiTA8k2tac7wWvOjuYqIUeybafQp6tE0m8gZpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797508750;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dl/1+IHCdhH7buvCurnryHOV+3ZeJGPJnm5Px5yjl2k=;
	b=5cPTK1qhvtwV0wXnU6Gx5khGkKhGBOS6EcI00kydaJmyWHBkZV6yCvrV4zdKehvbVfl7
	 fHOC8Swv7P4UAO91v2R6kQspK8onFYOPIc7SyfNax/OMsn2ssAoSuOnXNfzmWuVM4kOno
	 K1qZ9Qm/SvpMAsb6L+jCFTds3MAU9UtVGBVuD/vK+gOqTpQKICPOtLtw3Jmrx6Z8/aGz8
	 +FBbwr7rPHFX5H1I6C+WXQHJGzsT6CS9LHNbQhsKMvRVHmi87A/qVZxBB0Kx0WL0Mnq9L
	 NhKyeZlS78+VcDElnQ3Rg3hfQFIVwzrMW+cW5BmWrUuoK1YJMIAQPAxzngunXnu1+YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp1ptloK;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0839A606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0839A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qp1ptloK
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213922de73so7846716d6.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:59:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508749; x=1798113549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dl/1+IHCdhH7buvCurnryHOV+3ZeJGPJnm5Px5yjl2k=;
        b=qp1ptloK/YrCNneSV8a99dPz8hlb4OXMDSLMc2cHDk1khM6NXErqCHfAEjQaoJmGb/
         ubNWjRx9GGMeW6uLDaCoUozgQJUvFHRgo7K2bY1iGk60LikNCFYzzbMx27zg0Id3R9De
         ynu3n8oY3GcwBZsNOU8Qw9fNaABz93flBWrVcXx+WdC/jy8g4GntWnGRQ1y7SLFNE/tW
         XIJtME3uuxykALLMbtnrpHKTU5MCIrbtWfLXsESetp8GK3URw6HiU0OFG2LJZg/TL2Fr
         oeti4QzVHs7gHyHxi7766HMWV3HUtKRzYEWbScfMCWbwvnnWYtw//YzdRTPsKwVZZcmA
         bCpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508749; x=1798113549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dl/1+IHCdhH7buvCurnryHOV+3ZeJGPJnm5Px5yjl2k=;
        b=rrTeSq+5YerXIHxBzFJ5kkGkpKh0Y/DnmheLSG5uEdQgm4trP9HUP5E10p5HZD68hY
         bu49oUPXZZnc5b3lpWKy5ArfYsaISQARDzHxKo1BGgIZlejhNQh2cDGNJobhYZXj7rvW
         uA2czN2YAjxakDyJSeg4lz0mgow251y7W0BZV9jnHR6dEoeoDmi3/8doQglTlGd3jjmn
         Xvn/VZ0yru7g8YQrZVoGFWVcXrXlrFD29fLfW/uwP1GeihXfZkKVHrhtxISzXBfQRHdR
         gC580YNxlkF9LxvF7+INbh/eTyVMF8iPgUEf0Pjbf0+x0uBDmTyl6ETRGRkwps7HhzZt
         PqoA==
X-Forwarded-Encrypted: i=1; AL+hErEE/CFeLdodGdo/+dd57fCWaMcu9Hj2eROKCUXrjXtu7bXL8lMOBaDgwMFaDsePKtX0e3nMlCul6Nr2cpxQ@vger.kernel.org
X-Gm-Message-State: AB4q+uFUiZBaviHcC4ZPc0UGwXFPi0IvEiNqM/JfNw2CdCnsXiuetKfR
	S9E5+Q5Q2xaX3qF5emTpwp8pV+Heg3Hg9oivcygOmXkWLVRb3PinuZ2Q
X-Gm-Gg: AZFdTZdjJ7+yugKyYsqc3QF2/HeCAF8Yo5TTg2j2zrDJ6RCBFj/XgbZEuZOL+bVJbKw
	9QzTzV6x7jUeeZTrkbrYXf8QyYdRY3Pm67TfMwSNdhxl2fwfmrs9hz18eGM8bBRlk9InKdHVfeq
	Sz09j+vWX/bxNt4gTgSqX5EOPlPolVe3OqmD2wioTmCxGs66/1Eta5n2oY0Fx8RG5XnBWmZD3hg
	5aNFE4ewujnfz7nEA7mw61NM/rt0Lo3IIr8av1VElnZfryjIgyV1jifxawAFz3lJxFZgTFKX5Wq
	T6+CLGpx8accSw+xlCX51s0feX7xKh7tE/bEQ+TuGIAknLYNvE7+rAdoXV5p8WGgc/G20ucEbpF
	3KIP+ogWwoHZL6p/X8Spbkh8BmSd5h4HZOSzi/lQSRR5r/klScVwrcpnZGwC5zgBQSRMKNE2ay1
	j7T0/Uw90J9lcYi+xl1G9be407NM6Y9PT2EbajT7QwMZ7b51/5eBPsRSDsa3eq2Woh8RAtHDEnO
	t436gTMK0i7ySi8UFefbBhJJ0RMC4b2st2KFDS2aqg+jiDYD3S0HPxXSbycrVX/TdVXeOAiFwMK
	dNWMzviLbQSDPfQ/oCxLQsXa2JAKnFLlLx+yjagDXb0B44tfiDxF5730xgH2KEKssmf5tbng7/i
	Ot5HGjHgu
X-Received: by 2002:a05:6214:caa:b0:921:d99b:d94a with SMTP id 6a1803df08f44-924534d579dmr28741366d6.44.1797508748877;
        Thu, 17 Dec 2026 03:59:08 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358475bfsm41980526d6.40.2026.12.17.03.59.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:59:08 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] usb: typec: qcom-pmic-typec: wait for CC debounce in get_cc()
Date: Thu, 17 Dec 2026 16:58:26 +0500
Message-ID: <20261217115826.66035-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <6f792e6a-aeec-4c08-9ec6-9849d2a3cb7e@oss.qualcomm.com>
References: <20261217064531.71725-1-vladislav.poplavskiy2004@gmail.com> <6f792e6a-aeec-4c08-9ec6-9849d2a3cb7e@oss.qualcomm.com>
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

On 12/17/26 11:19 AM, Konrad Dybcio wrote:
> Please check out the sashiko findings:

Thanks, I tried both suggestions on the Xiaomi Pad 6.

With or-rid-detect-change enabled, I got an interrupt every 35 ms
with nothing plugged in. Masking TYPEC_STATE_MACHINE_CHANGE_INT_EN
stopped that, but TCPM then got stuck in SNK_DEBOUNCED on both
attempts with an unpowered hub.

When or-rid fired, DEBOUNCE_DONE was set but SNK_STATUS was zero.
The driver reported default Rp. About 130 ms later cc-state-change
fired and the PMIC reported Rd. I've left the IRQs alone in v2.

On all four unplugs from SRC_READY, CC_ATTACHED was still set and
DEBOUNCE_DONE was clear. Returning -EBUSY there could leave VBUS on.
I checked TYPEC_STATE_MACHINE_STATUS instead. It read 0x01 each
time, so get_cc() reported both pins open and TCPM detached.

The hub worked at boot and on three replugs in both orientations.
After a Hard Reset on resume, VBUS came back in 0.85 s and the
tablet negotiated 9 V at 2 A. None of these tests hit the new
-EBUSY path where the state machine still reports an attachment.

Vladislav
