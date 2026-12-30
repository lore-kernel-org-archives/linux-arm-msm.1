Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798668370;
	b=buK4iCKmigVpjTwVg7F9zTJp1oU7wSwWoOMPvSH21wxB06HUrsrG1GvJtCtDZ0gq+NVp
	 6Jdt13m8X/ANxgibz9YPk4paoPMAwhlbfo1u8gyG23Lt9B951nbczkZepw8VjtedFei23
	 xufDJ9TP+b24byTYJ55PJM+3mM2WDGaWUY/w4XIL/TGz3O611U6kojwwGeHSLsgpm3KIp
	 dRMHVL7LUEOXfRtWPZib6NiF2o5XMbd3C12DbBcr2kwVOCSKWs9Zu/KcPzLZ4nsyhpoe3
	 Lfq1GZGH9dqe+UFf2qJb7RhlfDex7H62vEK8yFsVJhnm/Dz0Ei4UX8VwtnIX3qzH1qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798668370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
	b=xJogweF66AqHph0gcvi3NqP3p4pIgekgWpCQFTnxZHEAAxutO754qjLThASBJu3d8qyj
	 zobtTViXIfjWnXRxq0refVFnG1gCdetlCri4H2fK3BySdFJOocMPXdhXPl+0ZXZo6al84
	 +FDCYrGe0sJNBQQ3xFToQQR8q+FFSEb+BK38q2Scs6CApL106PM3/EsAsn0B92N+XIiU1
	 x0j9i1fzRkz9t8rD69E7Ve19Fsu35iAxDyw4BZMAB+afnzFh0RswYttbJGaWl/4h0ulBE
	 R7q2ukV/qaVZu+sdGPs6j00JCl9fwZunebYI+zYh5kesvu/wjE09Ha8X61UDLuaVXtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFC4606A685
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 22:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFC4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnlMD9rB
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5603d476bc8so85718051cf.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 14:06:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798668368; x=1799273168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=xnlMD9rBzolb8AvW9pdk4ojAryCuKqDINeQ91S5T5gPKfDhs/0pyXbmpLV0RZw+tnR
         gmsMVToIr3eeebgqVWw2ed8y03js13zvbdcrqZ+wZ8ONQhDJucHhYpuMeV5dUCpHRtO+
         lPI11DxO9rUSAp0u1J/VqbaWWrLxAwbYztEZErgxs7LaPhlDstIIAAl4y3yPsap7Sst9
         msp8Xyp9E2gjnN+4w9CzjkTrTMpkojgTbT3U52gSAGNL6FBLPC3c89xqIl+5HYwXFra+
         O3RFtr1PYGxDnNFiFF2rm9MwwuQiBKJejcEuqaDh1SpTcB6cyarvwAc/GuAHp5kI84Vw
         o+9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798668368; x=1799273168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZR++Zpde+DZLNw0UOgAkGqDw43exKKoZhkN0SfueDn0=;
        b=sUjnrHzJHZG9YFq/+2E7u1D2XWNo4E32f4bARBDwwxZjvi//CZ/5Sb4WjsDVW/KvIW
         XfOIYZ7iwX1xY0IPXMhqhMj23FtEHO7Lt3Q+u3HpIT9sVXe65zCStytzT6CQ7MJQO+z1
         A3dGkNkSp0bQmCVaJNwZ3j8L7+gbweDhkJCCjmG7xMX8ghJJPsNEfCDklut3lTIuHLu6
         0I1oAFCTCXeT1d9FmqD3RvkSX4QPO7Zxese4Nn7TLFn9Mojem699MuSB3EEXCGVIYmWO
         biNIK5hA57wTh5RdpIDE89URL478ceIWGBLbRNxUfkD/K+3f+NpZN7xCv2YOjnV+TC+P
         h6yQ==
X-Forwarded-Encrypted: i=1; AL+hErGfolUsCT3Vw9ejRtA4FIQB2AAUnoU9rahH5U/nof2YsdBBrAmO5ILyuORPyZ04WNq9A2cjWikOIeXu9kaW@vger.kernel.org
X-Gm-Message-State: AB4q+uEwjCLvRHlkXKmfCg8X/mmIZ+nWyXFbMZ5m9y4oedfpL75laQjF
	utY8C/LGmdC2ZyEJ28IyisTkf+LuZPv1my1abcGa2/jh3Nnd0XxXSMY=
X-Gm-Gg: AZFdTZfuGIBBi3qA6otk0KMCmLRB31URELeiulcNgQhnMpSfWOoj5xikqJlpWq61Q2I
	+k8w/Ldj6CC3q02IPFY+B2XH1ywprKdYiZV1SGZGkQ/QjR7dx3AZ+EiBRtoNKApejn6cULG4UWk
	ZLHpAjAY6ESTMGIhJ+4JTZKUieON4B/C03HYvilbCn3g97J/3O768nWhxPjjr4XyAJtSeCeJoyc
	n5VCi5V291ivt6r6MKG6zoAJ1WtAjedVzorc8AwUYnxyyZg5qU61hJBqBLHjOSsgxy1t6i+u3oV
	SL7XOtFFTopkPZHE0Q7M57pr0JwWWCODkzJ+waBNdfYP/vlu3QlmRjaOj23PHXcExE+d+9tu+g8
	dXt/3pJF9j0LCr6Sjj7lVLRtCI9PwWKtny/PK4TwOb/0oXpwpmQ0BpjiClONRnbLE6BABQSOfPt
	DpSG0LBfK4h/U5kqXEEOBoaa2Eof2GGGqlMAtpzA0g5J+usdzkr/uMhHuczF6CQEUtnLokLkIRp
	ufCAh1BQJhx60qUe/lSIW0dH5g9h387laxiyFioB0oslVhPKnqyzQV7s0+K+GUCV+RpKrP2seoC
	Rf1WMjNCLxmcvIKAskQ48jDZIQ3Ct+c7wDUz3Yr7DtpPDF96ge/CMFGQNOSUrhgJZCwHdpiSmZl
	frkusMo+YQjLgXOooj0Y=
X-Received: by 2002:a05:6214:29c9:b0:926:a93a:86fd with SMTP id 6a1803df08f44-926a93a8716mr9270046d6.18.1798668368393;
        Wed, 30 Dec 2026 14:06:08 -0800 (PST)
Received: from earl.dab-ling.ts.net ([2601:46:900:b332:47fb:cff4:1d20:4f29])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249900e86esm250485486d6.12.2026.12.30.14.06.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:06:07 -0800 (PST)
From: Burke Cates <burke.cates@gmail.com>
To: hekatombe@gmail.com
Cc: andersson@kernel.org,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur-asus-zenbook-a16: Protect the OOB QUP clocks
Date: Wed, 30 Dec 2026 17:06:04 -0500
Message-ID: <20261230220604.549158-1-burke.cates@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
References: <20261229225524.52753-1-burke.cates@gmail.com> <azVrVMEgNm1nfiE0@d846a13d4d58841d76ad46512da>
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

On Wed, Dec 30, 2026 at 21:55:10 +0100, Troels Vognbjerg wrote:
> At the very least Asus' Zenbook A14 (ux3407na) needs the same change
> as well.
>
> I applied the same change to ux3407na's dts file.

Thanks for testing! The A14 uses glymur-cob.dtsi and the A16 uses
glymur-sip.dtsi, so this affects both packages. That smells more like
it belongs in glymur.dtsi.

Bjorn, Konrad: unless you'd prefer it per board, I'll move it there
for v2.

Troels, I'll Cc you on v2. A Tested-by there would be very welcome.

Burke
