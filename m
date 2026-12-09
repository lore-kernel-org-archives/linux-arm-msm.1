Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805496;
	b=kCgMN8346eSiDAQ8QIGt/tIqE7Wv6Tiej4ipKW2MNUEnr2UcNTZCDbsPZXFHGy45T1Gb
	 Y+ngQbOAsZWX3encXGrICvOiFnzHv+inGjCyWxHjXUJXxdrsyggHBegwi1xu1T6tyNaTq
	 g3AuJmOgyOgUnLdwVod00Do9igQTvsjib1evZF28GFGvul9R2GuE6KZaUfzwyd62Y07b7
	 DOWO0D/cjqmiEuK6NG8cxjWvM4RD2T59VrVY7u/Vcv3pgDcbnTobqf0okfn3vKr2xnmH4
	 irX85+8BmUIGiL+AIHUKVsa7Gh/HIIEnskMq69mywUjRetO6iQLuTSy2FxQFXxxNVXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
	b=pBmuY0L//JfMFC2yDg5N86eolxU2zgCk4rJC3ZLYB00ywlfJ1xb89Uf9kXXkQQ+KsXjq
	 YDrSmMfvjzRYOZh9unJJZhR/KSxOxjP+aUx0H+FgTtiU8vYCvqZfFioCVklITD1tYvjbc
	 sQUIfUgKbNBSd4vzScDiuSatFIR8l68fB8DLhyr8xVSj3XT4UDw/BKyIlfX5YcY6xSIjc
	 NtbR8EeAyrzXwKVjj8g7IyUsxY6hrUqK9vOGIuPZ2TKpC7clXva49snVoUk58Ul2iP0d/
	 TO4/GvkI9fdRHU8os+C7Bb7dFxGXeES3qTCZTybOmq14izAp5bP0jzV9+2IdQUQ8mqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NJptmZs;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5495C606A335
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5495C606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0NJptmZs
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2efe591a1f6so2715775ad.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796805496; x=1797410296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
        b=0NJptmZsHFRA2TqPDEI3T1atDzT8ZoK2Zafp5c9YVOZXBKoywPQM0WXUJIG7e+WN5S
         NBasAyIQ9nfL7jex8hbS5h4GoSoHWkuBZbn7Ks68d+l/9o9uxIWPy++kzgQx+6c/2ii8
         Jywx7M3GRiKy0MEq8lIEQXNva6X8l5fKTwmL8YueiPeeIMzKJaB2FX9WqHstvvbrEwaG
         IKNvaPI7nxQbNKIFsVwCvkEs9irnsOuylkEdzC9YpcEGVfu7tihuJfV5NmKZQFnghVkc
         HypKWZNInRsB5kBxhIUC46b4a574/Kr+nNgV3HRV7UWmEwgFiH5Zp2FpEbk0dYOlld0e
         E6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805496; x=1797410296;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8f03ImnVypuUT1TlYkjmHUv3MpcrCdmaUF2nUkuC8rg=;
        b=q2dbryj76zMW2xoKQFYBMlzeIKlU8uUGFfWeIOYVAo9RKb8JJB2IMRZ8Qk576Svn0i
         JpdfEQ16A/IF1a9OkANus0bsjX5E2/ffOCtJj8EhoVqMTKxnDWdYk5H964w34oZ/JU1W
         pPbLmihm9m+H81HTCGZTK86dVFDC6uPwERnyoYm7CIgghwy3SPEhkU5HFJcV2Z4b7x1c
         LGHQm0xJFKbeatQk+265YRgFm2b7sMYn2V84LMts1dnyrQKFUU2TwGyH2Lpoqk39sV6A
         JS9GRFWwZCCoZvayHuS4/msZkp286AFlfeEJCEh5QGhxY3pbQ8qQjsDju+N0b/JmvnMX
         gsyw==
X-Forwarded-Encrypted: i=1; AL+hErHJFWQzmAyL68uHY54aMlUDpVCWZfvSeHrEcTu1PTxBsgsarveYDCjavl00V+vAgfOiYa4Viva66hZZLtM0@vger.kernel.org
X-Gm-Message-State: AB4q+uGFab3KzyMtsVL6EKGWSZraDp1JY4tMyYkKKUO0rODSTld/73eW
	Pj1K10WDHIxCYjfuveJVB+DMKulTYYhZtQL1IyJ87wHDMHduRzB26pJD
X-Gm-Gg: AZFdTZcM3/bA4Ee3ftgqV6FDIIFlGFRrXBGezYF9QwOocMWQffnSb+1i1BTUiddgyJR
	QhwCZKRujFSxNHy/jJ95QQZyaWSq/TpFsmXaXCQQaQDzqKlYDdtUM1saDNZzCHxh5PHsgI417M6
	+1qmUuONSz0TLK3GKekOpmR7UkXCFOVhqFLXtSjxlRnAYLY/lnTQIJHuE4/uH6ZJ+2WOLJ16jID
	oGCvbpBDrQEKNQsSfJaO6kWvQnsvKvfiTwzQIR+f4tKmUh2DtGXlsXaF7a/8N68BSUY4Z+PTcxp
	VkMC4QVmmP/1m/WQS58lwa7xXB6eCv+HiLegjR0X78lThzty9L3PdlRQnYb0aDXFAz/zFOuuBdT
	pUBAJxEo5zMwROqwC2dBZBDV4rLZpHnMj/8HnmA8yCIgdx+xrnULtpqRI4/5AfrZRK1iXTLTKM+
	syOv+ixZZ3qnBdV5GCpGBs61dvhJ4myEfkgASbDBg7bQoUblQMqC6w0phxYj5ArmIugJUTtcHcG
	fcyJEUzZurmHeasH2tixxxWM9VmFAQWkptu0BDEbvnj6mObaJqpmcveX0hHFkf33737cuGtir3i
	n7HGmbnuT8rPAvA3IM0QqdevJJtUkeAKEakYLG0FubKirbxY4Rg8XmlEsLt24/lE5RCI9ksfJUr
	Q9b92
X-Received: by 2002:a17:903:4b07:b0:2ed:38c0:3328 with SMTP id d9443c01a7336-2f42c5725fdmr18141175ad.28.1796805495582;
        Wed, 09 Dec 2026 00:38:15 -0800 (PST)
Received: from [192.168.1.81] (cwgw.codeweavers.com. [4.36.164.2])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c334798sm11739045ad.5.2026.12.09.00.38.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:38:15 -0800 (PST)
Message-ID: <6fefb016-d6bf-4a4c-a767-7a9333e44a77@gmail.com>
Date: Wed, 9 Dec 2026 16:38:06 +0800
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
To: chris.obbard@oss.qualcomm.com
Cc: abelvesa@kernel.org, andersson@kernel.org, conor+dt@kernel.org,
 devicetree@vger.kernel.org, konrad.dybcio@oss.qualcomm.com,
 konradybcio@kernel.org, krzk+dt@kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, robh@kernel.org,
 srinivas.kandagatla@oss.qualcomm.com
References: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: qcom: mahua-lenovo-thinkpad-t14s-gen7: Drop
 serial stdout-path
Content-Language: en-US
From: Kaipeng Zeng <kaipeng94@gmail.com>
In-Reply-To: <20261205-wip-obbardc-qcom-t14s-gen7-drop-stdout-path-v1-1-02b7dc78df30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Christopher,

I have tested dropping the serial stdout-path from the Acer Swift Go Pro AI
(SFA14-11).
The device has no user-accessible UART, and I can't see any issues after
removing the node.
Without removing stdout-path, booting with init=/bin/sh leaves the console
unusable on the panel, and removing it fixes that.

Feel free to let me know if you need any other tests, or if I should
send a separate patch for x1e78100-acer-sfa14-11.dts.

