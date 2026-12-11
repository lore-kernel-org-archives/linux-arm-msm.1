Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008353;
	b=i2cxJUP+eRPeO8yriLZmcLw4bfDm9kQ29DUVk/Vm9vswB8ES1OkL5kBJJNTT+EFuNpch
	 AmXc/+ffoPfh8d53fRB43G5wr/hn6pT7jDU/G8gYoVY/3a0LTqOoZj9QuX1KiW6nYyR01
	 xb4Fv1zyhShngvg8NHmj5BO5IkAQrMOwPEFocLZbkn0XkQxpsFdlQ9vZWj7SR1+S1U9nF
	 jmdskBqpAWY5kaTy1g+d+b5ES9pGekwVwSgHKitQOC70njXxVlI5bm99oS0aoipBkZc5+
	 qwxlhvGZOiF+T0L9h7u5+NznA4BJ+Cx57P9Wff2i4E3Kc1mTFApHLZTiPHE6V1M074w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008353;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=bGCfwWAvxBkMSA2zFzdD8viu7AJltKJ1uZf6dO7s7nQ=;
	b=avuspDu4YfTvGej+CIZmAPbQxBs3HcmerCgncvuaIfIdk7MNhjHPwbwgGmYS/EnXb+Hj
	 TTYPH/9UYYjQODeK9Nb+x67HPYfHYljFhSTKJErx+AKBV577aizxRS2XLfFc1mlMaGzne
	 VsnSpAl4QY5MX372EYWIZvZW949WekiSLaoNepwSUfUJCo9g9bawlR6zrghsdP+nYDuHF
	 KuyXLxfS2p8S1im+5NUMKs3AnaA8g64ZW1DjeXR0LfgsKKqn3Dg447NHUsHLHsfHT+s/j
	 Fm3FvsWoEiDyooTGBdoQYZq5jgKOXJuWf+w01DpSBWDNqhfdj3ZiC51F7f4X644z68A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dawidwrobel.com;
	spf=pass smtp.mailfrom=dawidwrobel.com;
	dkim=pass header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=Lnkhs6yM;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10570606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 16:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10570606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dawidwrobel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dawidwrobel.com header.i=@dawidwrobel.com header.a=rsa-sha256 header.s=protonmail2 header.b=Lnkhs6yM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dawidwrobel.com;
	s=protonmail2; t=1797008341; x=1797267541;
	bh=bGCfwWAvxBkMSA2zFzdD8viu7AJltKJ1uZf6dO7s7nQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Lnkhs6yMOsN2HbWdjo51mbPtLUHmqi9sKt136Vm0o88Z0oP6wrpLP3oy1kbfyR+W7
	 55B9Fy4cxz3ohAenQwIlbLa289nEpkLXIFi6fbRGA1M/EaZZ9pqr9kx4sS6Usnk/yi
	 5H5dd6loKYUGv4ambxkvWfeQIKc0kUUyBDb94hcOLULEGDpBgaJIp/8Pqvuv3HkQLM
	 xpbOlxVzM0d4aDJzULbbjShPzIgb1ym4M/llK9RZYpGREyY9JaCe/K+IARRqBg5OtI
	 lXbSxXfREAz8IEASTwTrwjMfp8aK+xelFWdXXpKuumgAWxFDRIFNpULHjVEXEIw1Zq
	 dzlMVGEclIxLg==
Date: Fri, 11 Dec 2026 16:58:55 +0000
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>, Mark Brown <broonie@kernel.org>
From: Dawid Wrobel <me@dawidwrobel.com>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>, Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>, Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, alsa-devel@alsa-project.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Subject: Re: [PATCH v5 16/24] ASoC: qcom: audioreach: add speaker protection mixer controls
Message-ID: <79979f99-077b-4be8-9dbb-e14cbec5e725@dawidwrobel.com>
In-Reply-To: <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com> <20261204113101.1141644-17-srinivas.kandagatla@oss.qualcomm.com>
Feedback-ID: 173987960:user:proton
X-Pm-Message-ID: f64fe23209ebf22a8d3f2c5a87336b8413f0088f
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

On 4.12.2026 12:30, Srinivas Kandagatla wrote:

> +/*
> + * "Speaker Protection Operation Mode" is read-only status. Enter
> + * Calibration via the "Speaker Protection Calibrate" trigger instead,
> + * so a stale alsactl state file cannot flip the DSP into Calibration
> + * and nothing can leave the system stuck there.
> + */
> +static int audioreach_put_sp_op_mode(struct snd_kcontrol *kcontrol,
> +=09=09=09=09     struct snd_ctl_elem_value *ucontrol)
> +{
> +=09return -EACCES;
> +}
(...)
> +static int audioreach_get_sp_r0t0(struct snd_kcontrol *kcontrol,
> +=09=09=09=09  struct snd_ctl_elem_value *ucontrol)
> +{
> +=09audioreach_get_sp_vi_r0t0(ucontrol->value.integer.value,
> +=09=09=09=09  AR_SP_R0T0_CTL_COUNT);
> +
> +=09return 0;
> +}

Cirrus in their cs35l56 calibration control code also that it should
also prevent restoring stale data from asound.state, i.e. for the same
reason you made audioreach_put_sp_op_mode read-only, so=C2=A0their
CAL_DATA=C2=A0getter returns zeros and the real values are exposed through =
a
separate read-only CAL_DATA_RB control (32172cf3cb54 ("ASoC: cs35l56:
Allow restoring factory calibration through ALSA control")).

Doesn't this also affect you here?

--=20
Regards,
Dawid Wrobel

