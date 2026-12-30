Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627802;
	b=Qt2dejqgqcQq0ykimBjQjISqJwEJbCssI0FGDb4IqeLlDsRFN2Vns2SXyjSC5C0aJmVe
	 z/A5PKz78ySn3clrLOsyVJvKP+j88pJKdk+1YAL7s42GLlrJUzy8POan90frqlap+Z9Zy
	 YAt7ydYKzAf4l5M0c0T77vkoJJa9LkzA+jay/2zCxsCzuowoI1bdZ+EdNFrginBrjlYUT
	 d8H2acnbvK322forGNtLnqkAp1THdOS2Ue0DnPViuVHhvRG+UCcTGGAA0rOUa/T/+MY7U
	 JLg5lRYjf2jUoz8va41SWzR2y5WyzNXp4fp4vL/kzpty+tg7uwiscbzpUsai9e8FzoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
	b=xAwGUM6SqE8AzjaF+TLsOTtq6dCLZq5Z3uKRW2sfvlu9ZyclhGAKBsU5t25eSpVTzHKP
	 l3f8gCFH8fMYZRytT/blQgvz0knHvcsCczJuJfu+ymJ+w9pTs13Ap26pMHPA7JB+eQmy6
	 VV9bZOPYC6U5cqbaBGk/xRz6xXEVDOmnjkAbAq/4sjUEHGsV2ssCKy0TJ1/uUxGXhAZiu
	 lbcQZaf6+xfaUk5WGumfC3WojRvNY43fHudUfzjGCtKtNaO4/d6jxN93HNJzmJcp1mjen
	 0hwUb684oI1Y5FCEjQzzpPW5IBL/LAB7MWFzutUKv6jV5jxl5bSNpwZWIKZv5Mi9/BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6CUOz+A;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9F5606A335
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 10:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9F5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6CUOz+A
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so8546074a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 02:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627801; x=1799232601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
        b=T6CUOz+AeDuMW94yzDH9OAPaOdDcYx9NwqNacWIXYr8/J/91rQFCKK1fqKvlzYYc6p
         74Zxiko8Mwq3eE7rf8MFoDJHYiqJqviMntu7JQodR7bAHvFQsh19NT7bmrzq+olpG6lU
         4GZbt61FHtmr1nQMqvAJkL4100BPzMQP808tROyhcVCiEdpOvHOKoIhm8ge9aa2F6D9O
         B/jW2QICbqbbpRVrbusyCCoUyWFBdkKam+rA6XZ/UNHpd8+AiZWDRD9GQRb+FEnZbWP6
         6VdBy9bFY5ihgbPe1nTINhpoeywS3lJHgfhchemnFFrGGqExmGfaDryiC+okQxTDah1t
         eVJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627801; x=1799232601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mBA1iCsZupE/xUo4MzAicHFDqb5iYQkz0HJs5HQ5C74=;
        b=S86IGkb1WSBXR7ULnWfqqDFcTEe21LQSSHpfOMiWJdS6RWNiIrq6HxKKI/HxiQwm7g
         2TPM+WyXbh+nA33BeQlkkmEAY5qH4HROz5f6TLtmf7PFAIQMEn8VPDMyIdVwUIIhr5kT
         LNRnI3jbr3wPv78Yqiycirw+a0sc2y+Pirts1KAhPwwuLWvpnwZnDtYz8O0jCznniC+b
         NZUVs3iuWAoa9H9aJY5J079ijkD7aWAwz/VhedFwPlYNdEzs8sTbQ2DQdocAjzQjysDN
         H86+JpHBsiri5cuGS0chNsJCa1KCzNtay7L8XiHoia/LgyMNiQUAFTww3QYCqsMn2hBs
         D2hA==
X-Forwarded-Encrypted: i=1; AL+hErGu/S2n/OCfBa8QBQ5ZPvl0zxCrLZiDsT/afIjY4ETczs1FMG5mWEKOMpkhJlmsKjuInawVfmPf+G9tes9n@vger.kernel.org
X-Gm-Message-State: AB4q+uERH6iifUhvoHoQhegAVm7v0vvpKzgeWEt0KOd5pkv71XGcV2SY
	b6KPDid49CY+B8DOQjEjDwS0O3hOb6b9FYRH/JyUPD5c4cdLkEz4ov09
X-Gm-Gg: AZFdTZc9pa3tGXBmdSy5DOkZWxJ0XLEa7nbff0Jh1KigBG77xJxdpj1yCu+tBIRcq5c
	cUWLb+kmA4QwKZePbjHe6+aChyLZafkCeJ1Ox4s+2RaedROeKnmmNqAUjGQ4Z3dNoyWPhYjK52U
	bA8aWizPxrXKqdAXJgZPU+Cn0NqcAN7bIsMAPvyyeE+SCTFzWxr8FiGWL1pvQMhlv9lR11dkM8r
	5YJC0gt3BDpmS88z1FZTrDDwcj1dGGeExVAfU8ttFkLUeKl5vogq+IPNrIqfXEeb5vECSKnSrBS
	k+oWLqsmQkwrf97+RFUYhJVis3AVve/jjl9hQTexQgWQCayf8bH/GyGGpTDtNWcgEjfw62rZ4WY
	/rfJt0D5tbJ8c/AJTaCL84uZwq77CvPOhDGbNYsTjOVfpRMgdGIGL/w8SJ+7o3FRizcb5tEST0r
	h6j0e9NiAXaV30VLuuhnOfhSJMzeJ0/QNoS2YpjIZJrkbarO1MSI81n5VtJ6UGYx0tWpT3MN9up
	1vuE593jTxpU/xZ0NSXNyh0oG02vH48FTo1w3peoeoGPjfln8MvVL3J8jjrfe3Ml7G21Wskd3UF
	A01wiKDFxHhLc7ebWFHeGlINtWdYDcYSdbVB85CHR88kp3Vmyv68qKWLY9R+tdi40RSd6QLyplv
	ni+0aBw==
X-Received: by 2002:a05:6402:2747:b0:6d5:e968:e11e with SMTP id 4fb4d7f45d1cf-6d5e968e2d1mr8681910a12.16.1798627800791;
        Wed, 30 Dec 2026 02:50:00 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm8832817a12.32.2026.12.30.02.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:50:00 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] usb: typec: qcom-pmic-typec: support waking system from USB events
Date: Wed, 30 Dec 2026 15:49:56 +0500
Message-ID: <20261230120000.61001-3-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
References: <20261229-add_wakeup_support_pmic_typec-v2-0-12278a46ea38@oss.qualcomm.com> <20261229-add_wakeup_support_pmic_typec-v2-2-12278a46ea38@oss.qualcomm.com>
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

On 29/12/2026 10:15, Rakesh Kota wrote:
> Add support for marking the Type-C port as a wakeup source based on
> the new "wakeup-source" DT property, so VBUS and cable attach/detach
> events can wake the system from suspend.

I tested this on a Xiaomi Pad 6 (SM8250, PM8150B) on 7.3.8, with
wakeup-source in the Type-C node and my CC debounce and Hard Reset
fixes underneath.

Plugging or unplugging a charger woke it from s2idle in 8 of 8 tries,
and it charged at 9 V after every plug.

On three of the four unplugs I saw this after the port IRQ thread
ran and before qcom_pmic_typec_port_resume():

  geni_i2c 884000.i2c: error turning SE resources:-13

The FSA4480 is the only device on that bus. Could we defer the
CC and VBUS notifications to TCPM until the port resumes, while
keeping cable changes able to wake the system?
