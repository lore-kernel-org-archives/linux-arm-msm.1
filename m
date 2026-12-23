Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798051070;
	b=bDZf/6t12UhccTGkp/uTr7QudGX0pjEefaUqUE+SXn+M4WyvtLRlc82khG+8aePJ5vRr
	 ZO6V7yMBgwNcfVyEoUx8C8FzqXPfqDefQqEjTUpj0igJvWEik15uaEjDc5nlqg4snhZjh
	 GHhgV6tEWlpSxvBrddt66C8SDC0V0vtRG10YGqudCR8ENibQne8sYP3BzaTlrlRo7YqN+
	 Z/D7u/H6d3AYcKbbQsYbYTKSIiZieLTIezYtOTF7jIEvty66J11+Y8WvFNMo3GH6Ks28r
	 e7iohil+mhlUfBKTqD1ira5wazhLrqhl88p9pXOmysT4GQxRvIJQpzjF1q9x+5ftmEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051070;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
	b=fM/fTo7gTqlDxOPKT03G0zVH/1QOlXCIpRUQR3jKCOTLbYiE7l9tV1GFHTB2VQ6V9IfB
	 meER84DQV9PDy6X/MlNc7XZcSdI3v8rhbcunEI+vfdj8n6X8Hyrfh2phjcJZ60lRouMTM
	 PIbNMbBhYTD5N8h+MDlnQlZ2iqAAhWWTsZUG+5XDBKuNEW5RS0FTLPhDSwe2PxZtUNzZy
	 M7bTWexqhT2DKiseEIkoL+ODyDxhIJ8hzqUoSsNcKjXBMGnBZ8ueFtMdM+Fq6g9AQQuI/
	 QXWumCC4P+4hToWO5mHEc8z0tTNCa4jV/fHGJ7KqwRPrELxaXCFUQL8OcQuw3kao1Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJqTI21e;
	arc=fail smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0464E606A333
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 18:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0464E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AJqTI21e
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86288992de5so1577315a34.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 10:37:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798051069; cv=none;
        d=google.com; s=arc-20260327;
        b=NHe36BLhxYM9hWAwwJ53UF8OOj2Y0wT5RtfEAz5EOV0q7QW+iWU15vMpPg2Q9K8fCu
         HTwV8cMTdrVt4jVbt5VXgvg847+OkR3TPy8LiIenkmGFZXn+9+2L1faYx379YkUsMYbj
         PS7CW1EMNTOGMeNiVcq4xxJyYGMa24Rt5YF7Ey3gVLzYEKmN+z6EgKrBy54RZnPWWwnj
         RtRDOf5WMEKKJjETqZ0Lw1vqQru2M1igHHkW1+Kx8cdf7eSoEmS5kE0R/yQpuDhEpTEt
         Y+7ulWUDyuAr1ZH0i2h3vLuuGFl259NqbsSuVd2zrp0vCJlT2rgO5n21vPUR3rce2mBN
         9cWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        fh=2XCL5a+GkKkKHCPitHzQoGypWKYpCa0qSwuLAhbykhg=;
        b=eE+eZKo/MpUEVkg7lMn0958ImPgCvEJ/Q5CPf3JCIsd+VyzmxxmwyhzJjk2Y2s7ptW
         3H1pE+mrW6lDv7G/VXmes7V7FsTv9TxiSZJ6izSoeizEjY4iFoprSHuAOTZ7v4cRAKlg
         rjIR0QYF3B8swrWYKwTTSQSjN3eTUVmlmeMcBZiy9zuO2A2GN9KnyEe9KAC+EYCUw40/
         iofRe33zmQQsfSzKddoIAc+geRXPbdXYaSZJMijNCmnnX4YHew56NFvwGp0t2/I7PChF
         B9vM5PxOW5aa14j2QQ+ckzA8Bc1j0CCLHnNraWwHdorBOe8ryZnaGeZx4u/V2pO4Hq50
         zpBA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798051069; x=1798655869; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=AJqTI21evZXoNZ2sJs6bjhhJj368vwgKXCphVzrN9eIQJYjb96wybg6E97F4n7Ew3N
         zEEGmcyjg9NaMXILQ5gKcHexof5Yo0oHtDVStezC/yQEp9jQv6Ajfp8G3eJoo2NPHWJ/
         EeRGQHbATC+vB6a1cRouJBXA87l+r0agXxz/rTzfTOW4dAs/kqjEY3fDZmqwmN9NIrzE
         oh0Ee7wpVS+kFWsHPQvQd0hZ8meyPy5E9Qyh9GxPNhAZy6Jr+lhwooAei/o6ZuaCHwg0
         vgtvs85Axma3TsuH5w6/A9CwZE0h2VXNFaf6xi/6glo0W6xjEnKqyU4dfu0ph3rUL40V
         txYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051069; x=1798655869;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QaTiM6lrMh86Lfr3MkgCJU2nT5zWUhgOnnFP9Vq8QnI=;
        b=dWfyXVT1HiW+2QRftZSzyNr+bG7c5u3UVpKtcDrB69bhyWFyni6+y2As/eVKUbASTH
         YP3cXQyy6pEbs0uJx3lLfiqFaFJfaiklQEgeX8N9APrO6qEM2E3nP2fR3C26GtyRDC2n
         xG3+9bkinnNCt7D3ZCoWbdkST9TZX7FgRgVzQZzj/aINf3CnUXPaOZj7EHgx3TGNgR3n
         CZ/z/RxNEMUo4swN7QFkBG19N3sRJ2xcFTxEM3zLTR+oyxCs4WMz8SdqtwWGyZYtQxOn
         i1/fdtyNFYAzRXykoM7iKDeml9IyHQ0rnPK4Cjp9iY2KVeNRrJI2gW5C+A8CYyIJ7jvh
         9lfg==
X-Forwarded-Encrypted: i=1; AL+hErHu+nF2QTiYaDP9ftRgzMz2zeC4ah00vYocHgaRIEfwrp/3UKmOZSo0/W0acxMGITXS04QpvD7zt8KxJF2i@vger.kernel.org
X-Gm-Message-State: AB4q+uGSQowlQgAzy1p0YLLJ8sEioZYfe0TwQqCaCZFDR8KBsZFKf5Tn
	zRmBZH5V7EMAjVz66fdkfNf3E5ujgzxwQ1H9AUzi4JyqEBuwo2ftVNVpD4lMbGhBL3N0QxTFs9/
	92isEstS8oRScB1oQ/ISFcaxc0K2MEWM=
X-Gm-Gg: AZFdTZcgbNrO4AWoHnHn9hbdKNPuAnJw2uD/TfSL/Qj4d+aLGdfifSbDu/CeiKotXBZ
	BFjHI1ngGmi/D+FoToKPab3G+OkxuGeOIZ+Oit3FmEYMQBAlsoddijb8RA6SY5syN1ZoItEg3Xe
	LsGJsV+oIpFJWEP2nqdSVXyz26X+jFjdV4kVkwZfR9YIohVBIibFHeNtXYEX7RjN0ornmtK4Z12
	OWufBQw5cGC5Sy1J2EjBfWJd6ZNK4YugkKE+sFkeXf3ubIzoyanB/8tmgI7mm7XFNxtnUAmDRoV
	BMWw6wPGqLlMbIiMbvHhEUI6rLkYf1vXh3fJDR23sxWW4ta35Ov5VvrGDH0o+90AdUdqy2u4IzP
	47khCLSmAVEoD19ji/KhPKFpgWMJ3RSJQrKlI5MHqSPO40BgHrPLgr8JdtTZi
X-Received: by 2002:a05:6830:4c08:b0:7f9:555:1df0 with SMTP id
 46e09a7af769-866840229aamr4022397a34.12.1798051068955; Wed, 23 Dec 2026
 10:37:48 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com> <aypRUlGOmcN63u9-@willie-the-truck>
 <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
In-Reply-To: <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Wed, 23 Dec 2026 15:37:12 -0300
X-Gm-Features: Aa3M54o2s8NqT777s2KvoamlM1268mGdWjP4-wvSEFjGNUu5rT28BO1E7yHZw-k
Message-ID: <CANxzQdHwqY0p5Yd1Sy1jYUfadio5xTeV21xiXiQeyqkiOBe0Sw@mail.gmail.com>
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Rob Clark <robin.clark@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Val Packett <val@packett.cool>, linux-arm-kernel@lists.infradead.org, 
	iommu@lists.linux.dev, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 23, 2026 at 02:03:45PM +0530, Bibek Kumar Patro wrote:
> Thanks Fabricio for catching this, and apologies for the mishap.

Hi Bibek,

No worries at all, and thanks for the quick fix!

I'd have been happy to test it, but the only board I have is a Moto X4
(SDM630), and its GPU has an SMMU-v2 rather than an SMMU-500, so
unfortunately I can't exercise this one.

Fabricio
