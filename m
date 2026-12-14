Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238349;
	b=4QXi9s8UELCgQ2MPZ26SDafSLsqnxn5AnoDdhzounr5qWf/U5tmI9hrtpTEpSQuzeI3G
	 5bgzdNPYGrZ/pFNjCv2Mtt2V8ix2sjjHxmNRE8zOAeWSJEBRkIiER129f8ZFIeaipdWwS
	 tjf4ipKQY4vHon9jIOA+xYEPloHVIM8ssO6NOxQzpfTdzrk7bA44CRbgEV3khe7jEe9a7
	 HpcJazzXdlwqF33ubsy6sjrG5G/UrljM+WyY6688PrW+nSwE1g+5W/FoP4mQeMLO8lopE
	 9puk04CU4Wuo087aZrREli4GQplBtNDc267YM2QRXr1QqlECwZR65B+aflVYaSjeCiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238349;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
	b=doqbs7oliMuZ214bwVFAfW21bG9zpfFO4STcnAyYvbL3SFyI2PM50+oBFjWJ5N5BqjWc
	 Wnlcuvo1pqsZd4MtTO0JQUHSViJ52NXHA5795Yp6j4rr0oz6a0cjr1q5rrWqCKQ/078K9
	 jFuOOWC9bPhZX9KiynbXMmtLFsDN3xGe93/FfILK4y9JXwid2ogDA1N6/fLRBQ5oJsMqF
	 4x3uDL+95IvzsTOBtKk1vHWjH8klf18eBB4/wIHdoXd/pL1VGWJRdRoE5ODSxzgjuXy+n
	 VRnqXlujNeOxKF/S2i/YfjEyHPp+pLzypM9QJjcuZUdowrlr48s8RkTO6YLg3yG2lJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqcE2gyi;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7995B606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:52:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7995B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lqcE2gyi
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so1782096f8f.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 00:52:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797238348; x=1797843148; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
        b=lqcE2gyiBnp0yu4d7VBbt+AWFbPQwnEWuujrQDBdEqac1yt2opkNcDVCsMhE1zboBJ
         oNmAPL02i+SXkhUG664UdnP0EG0St1Roo0xTbqZK/NVa3gzjelgK/Hj82fK0gULr3K7e
         uZilridyzLTclZLC8pN+VCdRHoaoZC379H1x3tknFOGUhdiWs91K3HbXhFFztgUtXNL7
         gwDx1Ad6uA/0y1aF1O0xC8FU76I5YR4WL+obm3ua4HgbluT87RMyEWDBhels8lmv92Uj
         hfGcPI9npGClpGlttm/BA4P0E5O+WetktokAGeee/GAwFQugCm6fhZk9H4anZTA5/hYX
         9yyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238348; x=1797843148;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dNoEEFruQSZbOq0SFw7Byp9KCLGrKtHG23XtnywszH4=;
        b=rThCJ31bOL0pJ2Wh9qzheVj7V5ttIhULniJM+8MsELPQ4uJxUnGiZKCrgZYjZOhn4z
         OxxPO4XrhEPtI6Qa5Q1U44gd9EyzlY3T+TOUcbAJKlApO/QOqhOk5IPj+9/Yb4vZDtmg
         PFpgN+zpcFlRAh2ZUdaFyCxRmyg2/QoleazzewTMWMwrsPqZnv+BWV+/X5tk7vohI1nG
         qOtGKpa6totpZPVrk5ncq2V4pbrKoBAE4l7ANVms1yrpM6rm0ydoUjV+yAS0RXW1uP2t
         LXZR5mH69vorAT7MdwdBj10AvIv3dYnPGvYzTlp8umMyix1gXtaAjhJkV+ghxhbbbSFW
         2EYg==
X-Forwarded-Encrypted: i=1; AL+hErEF0zMPTiy2yUSQIsZ8IgPUAMu+hJ2GA1MlCsnQOWCA5YIrv2GpF18xox6BmD2DsKU5DEFLJOzczRPLUe88@vger.kernel.org
X-Gm-Message-State: AB4q+uGNmx1l2BJt5k5SaOHwU0o4WMjHqoxgYSskS2+G//QEREeJxvYQ
	4+/p7wF1HycSZaYTltGD3ainprW1cgD9rrwE6x44DSt4zTj5m/GroghdWYHZ1KDOLkQ=
X-Gm-Gg: AZFdTZdNZJ2cN3lH0PlWmit0NJExPnITmcplx0maJCPW/O7aa0bHiQlL4h1xDhZPUhJ
	cRkgNgbvHGNU9ktXPz4Bdt/U8hy2fLbk5Gx1s87CCSXlAOHDMIEq7gi+B3cMf24N+KVHLT/S2O2
	K3hd4L5MKd9a+wxJbKRo6w9yLuzJmJv8/dfeXW4QrSkcd+/2Wolg5jQu6sJZdbwZOFj0uem/4R3
	Vfri6JWAoY6OxzaCw9Bk0CbJBnHWQift4+zd0BhlwhG5m3/QQFV4mXlwGN6aVOzLhk0Jw5qhqyt
	t/hzN5PIMb4KPwxnprhR++aLc1gkYQeEfcjTSf6NOJdtPqLW8j36ievTMhyeZ7nUkEFx/1DADxP
	La51vG/0bmi8TG1wfRQW5U4l7QVIxpNaTCyaTwPfQAKnX9WforUaGDwF1WevVzB0CXu510DWh6D
	8+9podg0hF7M+wLYY8Z6UzRI2OrlaVZbbQGGbq4BI0vCKYj4l7GcKxHtLMICIdKsfH+/U8W+ZPl
	xXMAwLy/9Butta6FOHQc9qYRWqflAf/AttxbEw1iCNmzl9s0RiFpxfmPqZ3pnW9mqgJD2sq2qk/
	cAJXrSNQfC8+EHIS+SMZ7lLULixBA/yNsUpAFLDyfqFoKA31wz3tyLaP9rzx8a4TMb1O3zk=
X-Received: by 2002:a05:6000:2c05:b0:4b6:2bad:776f with SMTP id ffacd0b85a97d-4e558708269mr8658968f8f.33.1797238347605;
        Mon, 14 Dec 2026 00:52:27 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm8012800f8f.40.2026.12.14.00.52.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:52:27 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Bjorn Andersson <andersson@kernel.org>, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
In-Reply-To: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
References: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
Subject: Re: (subset) [PATCH v5 0/3] arm64: dts: qcom: add the Xiaomi Mi
 Pad 5 Pro 5G
Message-Id: <179723834678.2159851.2757046192208131085.b4-ty@b4>
Date: Mon, 14 Dec 2026 09:52:26 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2

Hi,

On Mon, 07 Dec 2026 15:16:55 +0100, Dawid Wróbel wrote:
> The Mi Pad 5 Pro 5G (enuma, 2021) is the modem-equipped variant of the
> Mi Pad 5 Pro (elish). The two boards share a design, so this describes
> enuma as sm8250-xiaomi-elish-common.dtsi plus the three things that
> differ: the board ID the bootloader matches on, the panel compatible and
> the WiFi board data variant.
> 
> Unlike elish, enuma shipped with a single display variant, so there is
> one device tree rather than a per-panel pair. The vendor device trees
> key the touch configuration to a display maker, and enuma declares a
> single entry against elish's three:
> 
> [...]

Thanks, Applied to https://gitlab.freedesktop.org/drm/misc/kernel.git (drm-misc-next)

[1/3] dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
      https://gitlab.freedesktop.org/drm/misc/kernel/-/commit/a9083f011185065cf8a5118ee16750175cf130a3

-- 
Neil

