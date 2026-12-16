Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797465168;
	b=NF5FJKQwIsz9cqhXWKbISBnuJpwoVgVv4k7gGQhZtzUx1Bml4Aa3H+LzHJudrwloFDxI
	 hNhCYKXAYcMm+YCbCEf+L311dZ2NC4DqQfcbXugKWjEAT7NmCjx6TPUbB0gvj3jS/BsY3
	 F5pfDGNc7JouGXNl9vHFICx05bb8G0zD9cs9rr9BUeEB1orTI+6YkQkWeIc/jh5qJdjRk
	 ROKr4npX1605eXUuLCtD5vw4AsFa+e+sNROdvlCqfgcUauL9ZfShro/mi7Tkb5iNzwj+9
	 0HjvL3EZYahOdkU0ZDDNLvkzlH/u1JqKincQvrZOFozIc/5bU/7wS+Rlu38ETYfR6UQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797465168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:From:
	 In-Reply-To:References:MIME-Version:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
	b=Ch5/7m99X+U3vPw1HLYnU0ovgzqhgyglMunD0ADIrffxcNVotzyiKMcauFOp0iAFKSkv
	 85zBXcYGXgE5Vg0n8lUEDEv/h6bVepxnhxoZbTGN03TRxT3EP9Mg95orRUSnWJnP4+36+
	 FiHiID0B43pzx6Ts0sZzbAqPAs1Qk14QPvXLYt7Lu9iAS93jnEN4mXcJx4zf3zPD8R6t+
	 oP5JiEGYXaJUSYL9tuMhusDpJWZnMt53/9Vj+2avoUWPLAh8mm1AWBzcoRQBJMy00bMwm
	 bfxmy2hd9EBMC58h32kTaTNvdHH7PoEc0AeiVPSpLOAv2RgObQdcRx1ZpHyVLtL+BSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yncf+1YR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E589F606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E589F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yncf+1YR
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-53644b28706so2576501cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 15:52:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797465167; cv=none;
        d=google.com; s=arc-20260327;
        b=mqpc7AREcvRPgDADq6j0wrlmK5Ettu8UEal2hmwgUNEE8oDSsyAKbVUjzA33ghTzYy
         OR5sBbzGKq3ExHbZ13sDNlmUOQYLnummlQFoANhvjYR8joTFY4HSwVnIMjuIAfzBv9qa
         C5hor5pnjq60v+ku1L0BZqZNT2qpP1IvB7gIFoWHYxv3S33/d2H4/0QXDwKSQLxZ3EQZ
         pZcD5yUYIk9e+pgAAkrQIL1KGu7a0SwY1igmVUj0Rk4WRlvnqMDCCfv0f1TVjDGIEgxL
         6NoppWaiv1i6+2cYy8ba2K3GWr3SobYrVkUom87Av2ludTNAx0zqD3kKZht5ZT3ftYyb
         HatA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        fh=qVkNlIyxezjRC9rplBMNaGnHw1bHdDfRaOqIabk/Ik4=;
        b=oTOCo3iXjw8QqX0QK+qGRjoRgcWDULf6L1T1eXfsb8atj72iKJe62BEGRHtq2NwQDs
         uQNLxNhtYpheEwkZAmGXLzudOr5AZ5bqh/9oejYi+0BPmlXBgiPavyOThhcp+88wyyq2
         My3bYdDNy8FPWStSMEH0frg4Bf+1kSDNrWLM6PoAq9xz/RRd2ftmUS9jg71stI3XNB1b
         6kaFQ3Xo4iRBfiTO+nehLk4YabP4Oeau44Dz3W4Yd09Lh+/eKl3kQm+aHVl8wn4BZ/Nk
         Jq+p3K6K+9GGONGCHssGX2IqAqzWMbIvqcaZjUbXXVPUz0ZexnkvjogdZ0ZARtkm/tNZ
         /POg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797465167; x=1798069967; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        b=Yncf+1YR56HchIPWWc+yXX4tC0Vq4sIr2TcRhTFOAz5F+j05SogWyD49wR0kZVk0WE
         +IoRvCFkOqFXOCvOpdP1c2WN7Dylq5ZJfTp+M8qFXKG434iBQ6TxWjrg2V/4IqTeOct1
         n443wsJFKSqUD86RL+scqBsK2y3tplkFhE0ZOlF2z0A+Wxhf6qs6RyqlA8YsnJd9MsYv
         7+TP7EpcuVvbZtoQv7sSkJENV973kNlssRXyL3cphK3q9YTlXOWarRBDUUhOtluFl4ro
         p15tU138aJM5LKj83cqRZRK6KgCz9vunhaXDNfqJSY3EAH7HnMQDXuQl6HSz5IC63a7n
         9x2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797465167; x=1798069967;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfyqc7kTUY7b+Qrrqlpi6aRtheGtqG4f5I6HDIqkLzs=;
        b=msBJQoT7il8H1meJLzim324y8ke62877vDdlolzPCl4zGZCC32qf4qXaWq+4MAhvi+
         Ry9XYn3JRX5MBw6j4K8RUdRd2nHPaMeGrPZ8OXivRz/JqjsfoipklxLh4Nqj4qo2Wpn5
         ep90xpnGWkruKju2R3ASOSXyEvIrqNFeGWa7+slbqmc8n8GSkDC9ay+WHq/iyYHOHr/9
         a37lMxlJVYnJnjhO+L1fTJ3lzhpT/xDz5UaNUCz8EHmQvwiKXHIxptuFVVRbrb4RnL2O
         fAX1iYBfsVnAvgxvRN7/2sILj5+/gHbwCQQ9QUU53rlXoOXjM3VoKRy8svue6LVgGvAC
         DdCg==
X-Gm-Message-State: AB4q+uHQFmIiCRGvH0TWZhVsP/UOh3ymfstWl1+nNg5wtmA6aqq5KDKz
	yU7RX2JI/zdE+SpV4ISE0AOV/BG6unXKHSxyVbtdfXoH4qls93MwO1O4kc4PWjURotxYYClj5qD
	kcTMqJQTKA8dZ64O7l1vyRq6w22hfPIs=
X-Gm-Gg: AZFdTZf2nypPv6qIr1ZB0CCtwSgMELKSnPRWSgblQLLF0OhLeNA3YFBCsBewp0JVp1e
	AMNbpUmc3qLMwSiy/1ly0PATGomxbEz1JxiTIb1bjY4HBVyqdKT+auPaI396ZiSPK8tB4TrbKNU
	fDx0vzK7+ENBOmyAvGIdub2SWrZJrQQC8MWKiljXraOMdalvOm1ae84ln3NH1WE2RfQJu1+Z0wA
	+IBHx7NgOKbnlsZv76SHYgqwVIRyycdczqcdmDhy6paW5nG6lKvBwOvHoO57tLMU7KcHWGS6I0p
	E1ov98lPzYoyiCKs6dErLscKVvJwQeFDkUoozWOsVYiUGNT5pJ4RqwE3hxYfaA3YrLLR714U98N
	yz5d+izpXXHwm0A5hCDijryurzSaKrqLJ5e0FBEmLFu4oEADS7KLchvGJfn4M/rg0liYWULMvJR
	ml4C1oCZdXU8hxR1Ma6tE=
X-Received: by 2002:a05:620a:269a:b0:93f:3120:6c6d with SMTP id
 af79cd13be357-94d466b93e6mr846316985a.35.1797465166845; Wed, 16 Dec 2026
 15:52:46 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:52:46 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 16 Dec 2026 15:52:44 -0800
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
In-Reply-To: <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
References: <20261207-arm64-dts-sm8750-oneplus-erhai-v2-0-e905e28a1857@gmail.com>
 <20261207-arm64-dts-sm8750-oneplus-erhai-v2-2-e905e28a1857@gmail.com> <b36e498a-2f2e-4add-8c8a-d8f0ad8bd55b@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 15:52:46 -0800
X-Gm-Features: Aa3M54ph4PL6Un4VzXu7Cux3OLwlHQMVGZUkJ9yR7ehUVTpvVBy4DMPtsJTFyGY
Message-ID: <CALemegE__WXYc43BjS-cEVxsfDnDEHdp9dxU+uiD5LrOShj_rA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: Add OnePlus Pad 3
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 16, 2026 at 03:43:50PM +0100, Konrad Dybcio wrote:
> On 12/7/26 12:07 AM, Lorenzo Golluscio via B4 Relay wrote:
> > +&tlmm {
> > +	gpio-reserved-ranges = <36 4>, <74 1>;
>
> Do we know what they correspond do? It's commongly NFC eSE, FP
> scanner etc. If you do, please add a comment like the one in
> glymur-crd.dtsi
>
> Otherwise this looks good in general

Hi Konrad,

Thanks for the review!

The stock devcfg image maps the eSE SPI device to QUP1 SE1 (GPIOs
36-39) and explicitly identifies GPIO 74 as nfc_secure_io, matching
Melody's findings in the original SM8750 MTP/QRD discussion [1]. The
tablet has no built-in NFC, so the stock firmware retains the standard
SM8750 NFC eSE GPIO reservations.

I've documented both ranges in v3.

Thanks,
Lorenzo

[1] https://lore.kernel.org/linux-arm-msm/f353a230-b9ab-4c25-846b-6e5f0e404ca0@quicinc.com/
