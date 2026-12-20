Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768379;
	b=p46Yx8ASDvpD8cbXZweaMoK5sYVi/efCsEG5uE3mUv3K5NgihyxyXRSo0bQp2RHYI80L
	 aUpRmRHRM5uveOMlewx/fu7R10iNwAZ6iMGWI9rp3lVmJ9f6VeHJBoddSn/8gDhm8lQ2/
	 cHQEfBvl4disuyk2F49OxfYvyyNiwvwZ4+ctEnp38FOb+F7stiQIdXyufbI9ulDgiVRWx
	 qaDepC31GGMBDAV4xMGACx6MVgXTnu9AvqISHOJGqI1WoJkjG2yY1ALQwRVquo8agoFOt
	 xcHjQfRFQkx7Pg8fC7+0876+FETwVU/0+1emlmrORkknTHd4MILc8YDgdve6uJ/k0NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
	b=1C2uiMpjvfHm9cN/uxtlytVaol9SqXEaOYRoFYiHVJsths+u83v0J1qp7gItBf1SwjxX
	 /6shnYtCQe0NJOfQBj3IycVzuEUUXYpLbLSeCoW3r65El/temef4NShrZY3s6HFV/EPvw
	 SO4gpkMImzHhWHNrYZEKnZiSl35hv7gjbGq/n696yrL5iGzkXsYzK6cU6afpdWUIjygje
	 c8EHHxDF3Q75ZtRnqlOLBhjeNL5VPGdpTvigV5/Ye8fAtZTa1tftlf1hlI1I03qLyLtCQ
	 sa6oXZ57YkgeuvD+w5Ce7lVo+Vub3Tb6pcYbHXIeNJdWDxoFokm/My73rnTpBWyrIfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9E2606A333
	for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 12:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA9E2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADxJ0VPp
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3bd7eed7e58so14456801fa.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 04:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768377; x=1798373177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=ADxJ0VPptMEfWxLV+6BFuvevomFwjrEm26XU47xKtU/fRuBhiXEEV5s9zraSE/qnCz
         W+l+hCRRQ6gQ3M1/wTby9e6nGTIRBmYmNQ+WW1PiIY0RbLkdpwqlZqJl9ty2w4vtmyH1
         riw8vL9p4XUNdfVfnMSRZKk46aUrDMKZ2XPY3U2K/LNmaJqT3BikaAFF9LTrNC6wi+wj
         l/jdEpe4w4939NW9jYlwje8OdgaKWVJGXfqNNTCqNfV03yuP9Y7kyi4doeXwsF+wuwl6
         CAJteAHyuFg0c0XejALC+gheHF+/pfey3zaeS1qw71/C7UJnK946ElwnhqmZrIfp48ud
         16Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768377; x=1798373177;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kns1tFrkSkJTc8BXDcsB8Bm+Jq7NEqIkFd/tanQxxHw=;
        b=bjkyYdcrBXBUSnyXAAbQVMMWbEDv1em5rei0KAOSRv1Rtt7dNPqaRDxU0ry44/+tDp
         eBoul8KQBdwm8RCdskGp2jJXW939lY1TcXoirGLA145zTkrYOvwbhbmI7oxgaiVsAhc1
         +L3xZAyF1cIbfjAcwb8bd8MPmSwJ8fSVLpf3QA7iue9tGinQJUCabe1Ylb5Md2sclYSv
         XCOyRm2IMvOmtlUl9LrjA1OeAC0DZEuBx962pV89s5vqeGrs7BpjHptNHe4aUs2Q+KRH
         zfJbt4wRVdqg2g0s5UA3sKwBx4NOTiG0Vf9WWhTgfygiR496dN0UUgvv1LV1Gpy1Sc4O
         VEAg==
X-Forwarded-Encrypted: i=1; AL+hErHfhUJMGtyUxuwiJrfdeGGeTH0y9iGGju5tHDxk7qsvv5MqaRF0oNzb2Fh9MznWjK6L492KG4t7G97hvVLk@vger.kernel.org
X-Gm-Message-State: AB4q+uHb1cZSwnd3bemiTkCUOtwPrL2hwziX26NweANZCBdboCdVToqu
	bEMagDAlzJukyrtJvtBWBBwTtHZ7xcg+j17au/ktDcMGM4DsFz33+NaW
X-Gm-Gg: AZFdTZcr8vpxKoCElPTG2J8HBofJBfQXLLXHaqMXloexKVUnHriVRwgwiDjfrCxXpHq
	u1g45STG9F/HgHHNMdMRtZ4Iy4041oSUdqIQAxsE0edAgecn3ZLUKJMnbrq3gAcFX5B4Phrs4/i
	H3zNKiQRs8qdOetiYr468f5cJx0GSsa+8DQszijLYrL+PyR+08tDhBM5OBuIZf9CfQku2MQsp5o
	Zs4YIQMkuB7rpX1ncLPgrMTkOiza/24NEi9ypwvh3rTEby09j6n3zIf6r9yxV5YySjldjGh6hU2
	4n21NRffi/LL46ZuRkUe2bF6zEbd0KjBMGPRFu6cnWAhHNFbjQU2KpClTrV8iwwnJ20rcTpS2XC
	MtmveKRWPvai2nC1UYgwoEPutyaAVhpzYHEt7+49h5aA6ac2nl1nL/gQufcwmGxjyU9PZgschJg
	FGNdT2jh4p0oN7OObEhaK2y61KDkKGzExS2+cQ+N67SB5CE7OfBvdInEHb9/65/CJQosfhTjce4
	UH5Z52vJlBb15mypYubIpMlaNmud/2AxxEpg+GcILTXUriW3mD9QGW48Ycb9WnLwJBOD1akeynX
	UGFoo77auDeB76Da5eCoTCLd2VBb0JIpb0P7sHV49UjqHWHWgC0mIexPJLE50sctyJh9CdLxt1d
	HVJaY7mR4EpsPoaeoWoGsRgnaEdTfD9EsuN3oHxgUdrQz5GPMIBbG5Asei7h+CgVRJGdzRISzM4
	avhwm/G8NIdy8N1hsInNgTk/mopBX8Av1BU6bibf+hlwDcbtDU6BVG
X-Received: by 2002:ac2:51c9:0:b0:5be:4754:2297 with SMTP id 2adb3069b0e04-5c580a593cbmr832176e87.58.1797768376612;
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1b4e4sm900429e87.80.2026.12.20.04.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:06:16 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	mfd@lists.linux.dev
Subject: Re: [PATCH RFC 00/12] Qualcomm Type-C support for 1st generation
Date: Sun, 20 Dec 2026 14:05:57 +0200
Message-ID: <20261220120557.3030322-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
References: <20260926-typec-v1-0-31adc19f32c6@ixit.cz>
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

On Sat, Sep 26, 2026 at 02:40:19PM +0200, David Heidelberg via B4 Relay wrote:
> VBUS support will be added in a follow-up series after this one is merged.
> Supporting VBUS will likely require refactoring parts of the SMBX charger
> support, which is why it is not included here.

With your PM660 VBUS regulator from linux-next (a56804a01dee and the
pm660_vbus node, 893c94f2df6b) on top of patches 1-7 and the
start_toggling change from my previous mail, the gen1 port also works as
a source and as a DRP on the Mi 9 SE (SDM712, PM660). The board DT has
pm660_vbus at 0.5-1.5 A and a connector with power-role "dual",
try-power-role "sink", vbus-supply = <&pm660_vbus>, one source PDO of
5 V 1.5 A, and data-role "dual" with the dwc3 role switch.

- Two bus-powered USB-C hubs, one with an SR9900 and one with a CH397
  Ethernet adapter: SRC_ATTACHED, VBUS on, the hub requests the 5 V
  1.5 A PDO and Discover Identity, SVIDs and Modes complete. The phone
  is the USB host and Ethernet runs without loss (the first hub in both
  plug orientations). The second hub also shows Ra, and TCPM turned
  VCONN on.
- A flash drive on a USB-C to USB-A adapter (no PD): Rp 1.5 A, 23 MB/s
  reads.
- Unplugging while sourcing turns VBUS off at once, back to toggling.
- A charger plugged into the first hub while the phone powers it: the
  hub detaches and comes back as a source with PD 5 V 3 A, the phone
  becomes the sink and the hub's DR_Swap makes it the host again, in
  under a second. With the charger removed from either hub, the phone
  is the source again within 1.5 s.
- Booting with a bus-powered hub attached: SRC_ATTACHED 6.3 s into the
  boot.
- A power-off while sourcing stays off, and the hub's charger coming
  back powers the phone on (PON reason USB_CHG).

On the SMBX side nothing was needed here. While the OTG boost drives
VBUS, the USBIN plugin bit (INT_RT_STS bit 4) stays clear and
POWER_PATH_STATUS has no USE_USBIN, so qcom_smbx reports offline and
discharging and never reruns APSD. The regulator sets 1.5 A once at
probe. Downstream qpnp-smb2 on PM660 also starts the boost with a slow
soft start (DC_ENG_SSUPPLY_CFG2) and at 250 mA until
BOOST_SOFTSTART_DONE (OTG_WA), but neither hub nor the drive tripped
over-current without that.

One timing detail in 06/12: each source attach first goes through
Try.SNK and back, toggles once more and attaches about 0.8 s later:

  state change SRC_ATTACH_WAIT -> SNK_TRY [delayed 200 ms]
  state change SNK_TRY -> SNK_TRY_WAIT [delayed 100 ms]
  state change SNK_TRY_WAIT -> SRC_TRYWAIT [rev3 NONE_AMS]
  state change SRC_TRYWAIT -> SRC_TRYWAIT_UNATTACHED [delayed 100 ms]
  state change SRC_TRYWAIT_UNATTACHED -> SNK_UNATTACHED [rev3 NONE_AMS]
  Start toggling
  state change TOGGLING -> SRC_ATTACH_WAIT [rev3 NONE_AMS]
  state change SRC_ATTACH_WAIT -> SRC_ATTACHED [delayed 200 ms]

No CC change reaches TCPM within SRC_TRYWAIT's 100 ms. I suspect the
gen1 attach debounce (get_cc waits for TYPEC_DEBOUNCE_DONE) is longer
than that. It's harmless here, but it may matter with hardware Try.SNK
also enabled in start_toggling.

Thanks,
Andrey
