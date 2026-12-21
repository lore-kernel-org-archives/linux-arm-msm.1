Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856949;
	b=A69nbpIpm0gHpkeUDFfFqP8EhsEBibbUR59C5GSSLQ5lO5Tf15M06EtDEdutlroJs8nr
	 wv65Zq3oasbf9rcMtTVQbqV0Z5D0bZU5wvbgZV2RP+ISJohRz09wRZbjZ1ecvFgt9r2/R
	 NkSF0f0T9i47hq86LZKHMo+oz79pE8GJw/7i1j5y/gccF4/neM53Xre3AkFeC8TsG1bYX
	 T0HdMzQsR9M4mBqu0YyY9Gh3A+P9OHaPGr3k4BFquNthI4PFaPlAhdyv4NpuOb1wBfkHJ
	 ilMHMiLY5yOQuiEDNwHKNCZloxjEygkyolERZiJK+OLAE5LlSZmZLoDv71qYRyFQ+GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
	b=tMdGj8eSjzFgeWJI4VS/qAuQW1Ns9WFyXKOjNB1l0DxOrREfsfwKX7y9OJCB/WtyvtOn
	 Y+2HMpqi1z87vtcUHtk5O0rx1ISfIOG2cWuLt4Hp2RMe1XzgODjQpsQiXwJCpwe5YjS7h
	 uQfbcZqtKjjLDjYLuzvEQXrn4cDP42uFHZhHLQje70dHLiBBQzPr8/deczFSHU9prAjbJ
	 p3jkNFcR+pnirnDaaDD1WUB0qaNWOvg9Sqsr6U5o+usISawjWnCThoOIgns2NLU+UW8Yk
	 aVMWwx7Njz5PO4R6+vHUadLl2no7uwUGPjj5Cy8bDi7iAz3S2aOJ/BfiEpVSUQ+0Cag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8Md3yH5;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873F3606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 873F3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=J8Md3yH5
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed8035ab61so91744f8f.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:42:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797856948; x=1798461748; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
        b=J8Md3yH5OIs/q3k5bwD49jiAKBttk9N3bJ3nPErjqK5ipcvsKggz/AVxVxUo5EeJ6v
         hvMPsE/hdckK7Gt8csznswpGfXBzo34bL9Xeii0sylgnPqidYgGO4OPU8wv7ZCNpCE6J
         hTIGFznba1tseiGf66MLMBJ0xpUv1+Zff28K0yERtb4zmQaYlWZz9bHOJpgvD2F2xp11
         lGeaSGCnyyYC8sTa65s7jcd3xF/R5H21oqO3cIFtMrRkxPNWCKivuPxL/8JAJxuau1bg
         jgPysQR/fxirvyQKKNcxVbs6RHAbKIGdp+1XutCaiMyRaKkRH4WFvH+Wa/xJwHlpfqXc
         GM6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856948; x=1798461748;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L2TSrF2lukQxCFD2kXwCdfm/TKYlzU/tiuHz/8Cules=;
        b=il1kU8T/2RejHY/GCF5WdgJkEsi2AD0Y5L05r3eMgglPgHHGMpnf7s2S/7U0GrTM5C
         OdwSSYGTH/YXc7GN6JAEK/y2RussHQF/1KGgbqhymFog9w3XbFTyjUVicR/vKXDPfZkQ
         IgjXFEjsUPyb6gkjbURjqK7O8tnAMwd4M8se6flTMMcdrvfPzK4WEQTvJWceXCcojAXj
         o9SdqXCtDCUz6MG685og8TY/TWfsuBCjpRe1F+OXKBXWoGFHc5hI9UYV65no7GvWQrIj
         4B6h2kJIdyxu80bbZnnDmPjCJodgeiDHkr5j8nLvPVQcpg0F/b0GSGzRgwYH5KhIvP4+
         cmGQ==
X-Gm-Message-State: AB4q+uHtf2US07GcYUglxkT0tqxzwv0CepbPnjwfOtPo8JNn5S8EHRgd
	cQzuMKpAx387lGc/C33KLfFd0IjV/GxT2OTMfDKFHrStRw9mnb6pPiIzja5yo3CZ72o=
X-Gm-Gg: AZFdTZcfEVtDPkLNAfR4HXiOiwLcohkjcpdlXpblfW8R/VMqLUTbf/Dk4jRLvon2fhK
	J6fO6lPquP5u6vjCC9i6nSIsNiXYPmj7xTKuWF3t80lq9XQ0bYgyHXIVsMLWullkn8I2u1mkP59
	xu6rRrHJuTGG8vERZU3ERJbwJRCk1x7Hbh56Q3mhTv+vCTdKnO1b3KP4ohAiB7CnP8Eem7PR4Kl
	HXywPWZqa2ZcslT0YrbMXVfyxmIEeM7bhK3DMyDsIcyXN4Ey7XX8/FUMnLg35w08Z91Z7Nz5nJr
	ykm2cQjmgkjjRP/0PTeoSfaMm9ic9zKwo41bYqDgQpqvpUv3QFTlfzfBv0KtaF/D0khY8QvojnQ
	MxgCtDR9w//rCrJvCvkmCrR/iuydr9aNuWOG0Kv5ZDxgZSqOJe6DdzD4nxLts/MX8CfbeI96sMi
	XHtVdx5MXrwSdj8ov+5HKIL3iUWXwsVidYfx5jfl50H81cF4KRe/QCr5Lnagn1XlDsDbcNDW2Io
	wGifDCSpDtFeGnt/pdXX+p5ONY2s1YVo3E1146WbrnZ0svCSVDCnbMZwcZTnKcchc3AWHawoqYj
	j/ySNYXtj55/X8XsYarNM3mnhqE/ja2ZkRBf+jqJnZVR7OfZtAcbvy1hiKeBZA==
X-Received: by 2002:a05:6000:4912:b0:4e9:e0df:4262 with SMTP id ffacd0b85a97d-4ee52cae8e7mr14615355f8f.16.1797856947927;
        Mon, 21 Dec 2026 04:42:27 -0800 (PST)
Received: from [192.168.0.167] ([64.43.146.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eedde09ecdsm16962090f8f.4.2026.12.21.04.42.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:42:27 -0800 (PST)
Message-ID: <e3936850-0db1-4cf0-a666-1a7cf013c4b5@linaro.org>
Date: Mon, 21 Dec 2026 12:42:25 +0000
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/9] arm64: dts: qcom: hawi: Add CAMSS and CSIPHY nodes
 for Hawi
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
 Suresh Vankadara <svankada@qti.qualcomm.com>,
 Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <nmWoHaHcSiws9rGpmgg47PDtPFyefxEyARxTbI_mo4Mb03SqQ9VZOzsescnGKU1odAGSgb9YvBtm0YKhOD1ytw==@protonmail.internalid>
 <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-1-7ab989575adb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 15/12/2026 12:08, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Add dtsi to describe the Hawi CAMSS and CSIPHY block
> 
> 3 x TPG
> 3 x CSID
> 2 x CSID Lite
> 3 x IFE
> 2 x IFE Lite
> 6 x CSIPHY
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
