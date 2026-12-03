Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261970;
	b=Gv/TlM2l+mS1mT3ryHrhz4mdBK2vBw2uV8+uKp3Nm6WYqPMVtfMqbeUMYZyVwU9IRoO/
	 4TcnnDp34OSNKTXvPxvQzC0KWqFAoGrSTwCNqPYjeyUNDiQ7TTYW1SdaHZM+y2puyYvA+
	 cBwt6CL2dvhCGUVIeCzM1ENzgDNivEJjXL50tTF6HAzETfMjbTJW4mL1QwR/j0AuRDWO8
	 bu69gWfGoX6IH4tpYKEq7vchjnauNYjc/c77iyddELBZ1ZJXHRLnOcG2Rmp7ADbCv0jJD
	 SAT8jXK29w7AOAS+Dn9dkTsMGHR5NpSgeBpR3WzYh78Eelpk2VcVnOqxafnbH8GvIwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261970;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ejSsTwwwAIbKSD6NRWdyOG7OCm6iV8OUrVKUDcYI/84=;
	b=HRBrLobBG0PSo3JoNGRN2OicAwD7WNWkxpRd4NRKiOPS3gvfRTLPOLVnGAUHyJ8hTori
	 jKvB2xBKF9DriPvgL+1pUiDgzzSnqaIkTnRIECPchJbiVbzDufUjrGUXVvpXFUMevaJOf
	 m6azDMcu38kbVzvcbsGh3fagkQxHv1YdZf+8CVz1Hi1ydPP+0Y7xMPdscI6xBqqt+blNT
	 NmS/YSt+jGzeiPQAnTZWgvrr86E6v8bleZ4d0cRrE5iYxXiLOaZyJotIVbmg5Llfm81Y7
	 Zs5liq4wiT7MsoveeT9DFZx8rcH8AFSKSkcZ4XH7MBaO5ZkwglyoYxKQ7JzHrl/3+2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTfG1wJs;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 130A5606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 01:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 130A5606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UTfG1wJs
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b43d6c3485so1753560a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 17:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796261969; x=1796866769; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ejSsTwwwAIbKSD6NRWdyOG7OCm6iV8OUrVKUDcYI/84=;
        b=UTfG1wJs94syAhDuBso8vTQqkBvhAAbUEZukRplMG3SCY5C+OxngF3gbsh7Fo4Bza3
         NlvV6KdSO084KmYTSQQv7hyGg7iZ71gqUPsdIj4dAd3vaVfqL6HsrizNRkonMITbSen4
         AKNXOEX1LC6vpDPFBuwVcHdtFoQqEC++WVgrRcc8t48keUrXpv8zxr28S2XQMVd6RlVw
         fw44WfXdkA2wNli/K7mpFA6+RanThoSuGBtaV6ZNe/nUJt4xV0DskUD1Y72NwL9NYOc1
         MCHpJeDIjxIHX/1nBGrKftHWMg93lYOY61JRXGWjszqXUxmFjHpbgwC65zLPHAuVHSdo
         Hx4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796261969; x=1796866769;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ejSsTwwwAIbKSD6NRWdyOG7OCm6iV8OUrVKUDcYI/84=;
        b=YFtL6tz4VA16TcQlSf9T2v7hh+Ql+psuiwQLb01AkY81YmUmYdtBZ08j8b7HwImkXH
         YfFtlLI6G7IeQOs3g9h3/eFqvAOxvnsLMTGwWs59da9OQ/YqSY3NfuUaEby4MIDIn3b4
         SthnIFlIRvSL7VZZNwQiybGvoK+fDsulXzRyDHukuecdC85949wkkgCX2G+0KpN3uggX
         RJ1NCWU08zO7N5XoHiK7zuq433uAJnNQi1mjDT4L7bPhsIgvX7QxidHKFce3vNIjqeAS
         5SUGK37nyDy40Npxqo9ii9+fEyOzbyVOEtEEGrW4kbucRLAugQx4s37YmIW/1zbUkoEk
         hW/g==
X-Forwarded-Encrypted: i=1; AL+hErHCYIM+nbRLhbGa6zm4XH3ExW7iWfiJdgdh3Qm4GJfHbwmR7Wuhx5M8ZXRKESN9XPBPHMMbEdgAHVnIj4ZU@vger.kernel.org
X-Gm-Message-State: APuU4Z+RHKRdk7jSZWT6Zs4+n9IeWKIOorzain6y4YfK+vX0nMAcgYiZ
	AzyH871YFHLEwsk3IfpVTRNsPF4RKvLljcFsITyVQT/NRUMGs+4GSsAF
X-Gm-Gg: AZFdTZdcqftvTmdQb0ktUHzPcjpyq4wyLqE/wBzT8+ljoi5m5f3Ell9IkwX3U5avl9D
	023DzIhZzxpUfSeDDKZyDKQLqdzwptaBky22hTzw4oi1cCssDXAVFvzuPj8Y7U4fzkh9hDlxuhr
	we+cmsnDWb/bLbvyU0bNUi7MUEFhQzVWZDASWPE0H/TpuOyXX9IIFw/MTCeLqRCi/1RA1PlnEam
	7R8BIYCDTPEAftF04EPtSIyvfWJ4LUY063M5N+FxaZVhViiKX8BmWbt12ba2XnI2ME5ddmPlIOs
	+e9aVbXEP7CmIVB7e9TLqzNY2giZFMQkeV4wJmkEsGUe0zF9mSOE1w1o+m/PMTz8iEXuqmjYUQD
	b1rj4pru/rHvQq4XoODT9iP98d7OjoRsAx/HZTNSN9ru5am2WTQFJCJ+mvhMPCLZ23pETh+qTkr
	4BKkuyuB2xGU9H+0TLkmuS1/7rcwLWKkjPQ3A80RGCsfilattlM536/kixiFIG2rT6BKkELqA2c
	5DaQ3iV2lpAzXBAPph6iL3Sp3wpwWkjUQbZqrDXqL8bmGdnS1rYnFYAJJXgXw4B0i8JCAJo3FvZ
	pmnrB36/XeZfydUZMifq+EStkVjZEvPNkehbBZbiF+Bue1a0mO/sPA==
X-Received: by 2002:a17:90b:3b4b:b0:3a0:c1b1:45fb with SMTP id 98e67ed59e1d1-3b5cde83bedmr523518a91.0.1796261969170;
        Wed, 02 Dec 2026 17:39:29 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b09:1af0::a60])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm1665862a91.7.2026.12.02.17.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 17:39:28 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: andersson@kernel.org
Cc: abelvesa@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	konradybcio@kernel.org,
	krzk+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	liujianfeng1994@gmail.com,
	lujianhua000@gmail.com,
	robh@kernel.org
Subject: Re: (subset) [PATCH v2 0/2] arm64: dts: qcom: Distinguish Xiaomi elish display panel variants
Date: Thu,  3 Dec 2026 09:39:22 +0800
Message-ID: <20261203013922.3925904-1-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179625164024.296460.14944576618373003618.b4-ty@b4>
References: <179625164024.296460.14944576618373003618.b4-ty@b4>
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

Hi Bjorn,

On Wed,  2 Dec 2026 16:47:17 -0600, Bjorn Andersson wrote:
>Applied, thanks!
>
>[1/2] dt-bindings: arm: qcom: Document Xiaomi elish panel variants
>      commit: 2f7fbbe5931b74ecea6fbd4a215b4ecd3b050435

Thanks for applying the DT binding patch.

I noticed that patch 2/2, which updates the compatible strings in the BOE
and CSOT device trees, has not been applied yet.

Since patch 1/2 removes the generic-only xiaomi,elish entry from qcom.yaml,
applying it without patch 2/2 leaves the existing Elish device trees no
longer matching the board binding.

Patch 2/2 has also received a Reviewed-by from Jianhua Lu.

Could you please pick up patch 2/2 as well, or let me know if there are any
outstanding issues with it?

Best regards,
Jianfeng
