Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413621;
	b=bfJeAtIWnp9UPzmSVC/rG6ZoBu6wO4STdcNuxo2KKM4NgyWhj04RPU80aL9kiKlFwh7x
	 jqlhqD0BFH8lTy924514AhvLCk9YcUqKWNs8WUC869CFNG8pQLplnjBpCAj1xjO6ZsSqf
	 jTRtxAaAF5csTAXOkzjfQpN0mUNt94q4Y8nwMGEfs6cY9p9IlitlTIkxDvfm5AtMb5hEL
	 mdsWOCqhpBYlh1sFhOHmSQQcTk3wCGRNW1Sh6uMryPOoI4W/sG38QamaTtI5pGKnWqkec
	 g4dLTfZj3CGz6bZVjlIH/rzD5GxOGlqeYk89LDhcO+24cY13atHFNiy/ySzYsXBgSeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413621;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:From:To:Cc:
	 Subject:X-Mailer:References:In-Reply-To;
	bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
	b=PboPRyPIGsTV7hLg0I9AWVFvFzwYBH1rY23/8rC+CLcq9/6Wpbg+hfVM6IbBAzmZ710i
	 g/xhzMCPprOrWElJ/sIY7Y6joZ8MYT+/u/6G0ZV/QYbbXjBXTEeARHfYwDbLf/ngXC7wA
	 Sbh2En6j4ftuhN8LaW1FJnxo84sI5YPKyZuZVUdrc8M8kXvURTnqlDqFqJcsyr51MSRZZ
	 pI/cnmVYd0JSE+tavpB7DDwjdz3/b+JHEKGSyI5gfa9Bn2k3Iw/XFKoLrZrTScTo84HG7
	 nRbUY7yLY+UB2u4KE5IdxzfPVdR0N8F/DlcXwrtD+ZH/aY9hYZU6+U5/u/NE3g3I6cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EMFCrxOH;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D041606A32F
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 09:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D041606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EMFCrxOH
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so1275730a12.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 01:33:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797413618; x=1798018418; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=EMFCrxOHwxM9YGnWrKfmgznA7XmLHh49+06asWy/pXcuWVO2i/PDdQO70W0pj/ny2d
         fkFY80AaguhKf4lwsPbWmgdAOxiLRgLZq4OvitrJnj3MD7ZAd+RjMe4GvW/wIGeAZM+X
         qfUmPoCcVyvbpcVdK3pywXDP8CVBz+eSmGJnuqmFVyl11sDR1VxPvpLRjDsSWt+V6geJ
         JSQGOQUz5fId1do5p5s/gz91q16GlLnK2UPVD5UDeOsZUF9nzF08yaqat28o8y30hFGj
         5MRKmQbtto9f32m0mZtoBGWQVx5eck033zABXFhWyN2D9jHsAe8iJsk+ZfS44R25cRUH
         WFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413618; x=1798018418;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Um9QHgLIJ9zATi+470s7rplOWdvmce3xWJ0lxD4HKU0=;
        b=g/WpBN/5mdD5JxlFrZvZNnvQHFQ3eoOHH29pjl3iXENmXMidYyGYEUPAIBY0BL9sbz
         0VUUFJc9aIFCjwk4RMb4QFp8/W6LYyIPKmX3P4mymfMwjYbu/XC9mptmvKk4ULxLwKSv
         CQmEuhPF+OShDdqnfU8PA8ZFmHcMKEOKGEmILcuSk1YlqCSwxnnrXxY+mto768UXznnQ
         3WBkl3nOUfT2z/Y/9bgBi2UKnWjdyUEojMYLADEDdIzq4OvBbgS2tjFGf2dzUqm1Kz0f
         7MykW0tOEN3suVujMkTPH8vHhnBGiN3/pkufYq/isalPPrh8IN/FharzO8hWy6ha0DPw
         qAfg==
X-Gm-Message-State: AB4q+uGWW0W2S+dJYeoDAK4GFtglAQVIRocqUt+nPtnAPdGixWAhlwQT
	vBSBxdQ/CXG0fWaDVwVUymnjixNpdexug8YYBv2HFxtLVH/N4EtMBF+jIdesft6bq+cmWmX3KhI
	70OXg
X-Gm-Gg: AZFdTZfLOiPmL0Z5ZhV/nVMZoQcFmYiBFYBNiWNL2+mn9rrsPNF1YymC9n00eI0eKoZ
	59KtNWi+cBJxH3/EtMPXKVnoC0NHAUy04UHd0du+CshU2hJmP2cumswxcNJUf2LOnZOzIAyxO6k
	Nh0pCR7RFo7C7mE4yXqVOwvWSfbuAlqEb6n59f5Lys+EJxBsxOsnfMj6s3CoBpBB4V3u2zV6cip
	UTPDxfMs1Jx0Y66M+3EkuMn5iWMN39AhqHQ2ZvqK4eT97LGc5vVCrgXLvdzqELYVD3HQA+yK13p
	Tfp/i7bt6EfTnpbePG1TfN71ZhxtqvxpUbprOppLVDtWdRjPOudHpZ7hVb2Un9G/ddIRRaaNr3g
	4RGGZmSlZWRDSA7YdK6XJ8BWgpbxJsNMqJnka+1q7/pp3OpM8EaRBhrgeJ3QSYvia0nvBEzcXEz
	tDch1v5A89rvY6KOmSURyZOpn1HlLQZ7JOoljzpmcvYqMWZHc3GI6AXlfsUE+OZM9Leb06L0ELU
	SXDrHeAExYJaVnhZ8AZL5bw9S4HsIDTEfUw+oW4BnkKnSNWM+P4MbZfiMkZ2aLJ4W4B8RjMX4zC
	yYGo0lMKRvRdJrEFqpLuuJwAtG6gA61Y3T5o6Ti49M03qdZdOlO0YB+B0GMUjzaZT4J3drh5qgV
	SnTOADJEAGEVfjmtkVao=
X-Received: by 2002:a05:6402:c4c9:10b0:6ba:1331:9314 with SMTP id 4fb4d7f45d1cf-6c92f210fefmr1080968a12.4.1797413618693;
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
Received: from localhost (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c971a5955fsm531922a12.27.2026.12.16.01.33.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:33:38 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 10:33:37 +0100
Message-Id: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
From: "Luca Weiss" <luca.weiss@fairphone.com>
To: "Konrad Dybcio" <konrad.dybcio@oss.qualcomm.com>, "Luca Weiss"
 <luca.weiss@fairphone.com>, =?utf-8?q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>, "Dmitry Baryshkov"
 <dmitry.baryshkov@oss.qualcomm.com>, "Joerg Roedel (AMD)"
 <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin Murphy"
 <robin.murphy@arm.com>, "Rob Herring" <robh@kernel.org>, "Krzysztof
 Kozlowski" <krzk+dt@kernel.org>, "Conor Dooley" <conor+dt@kernel.org>,
 "Konrad Dybcio" <konradybcio@kernel.org>, "Rob Clark"
 <robin.clark@oss.qualcomm.com>, "Bjorn Andersson" <andersson@kernel.org>
Cc: <linux-arm-msm@vger.kernel.org>, <iommu@lists.linux.dev>,
 <devicetree@vger.kernel.org>, <linux-kernel@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for
 instances on MSM8974
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3-dirty
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com> <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com> <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com> <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com> <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com> <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
In-Reply-To: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>

Hi Konrad,

On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
> On 12/16/26 10:03 AM, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Micha=C5=82 Szczepaniak wrote:
>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>
>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, =
GPU,
>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU =
v1
>
> [...]
>
>
>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>> for this platform lately :(
>>>
>>> Quick self-update: tried with this diff that I made a while ago and it
>>> works much much better! When starting up kmscube there's still a hang
>>> but after it works.
>>=20
>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =3D
>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>> that's the parent) is what's making it work (with that initial hang, but
>> still)!
>>=20
>> Dmitry, any clue what a proper fix would be?
>
> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
> gdsc vote on that (also on a4xx, but not on a5xx onwards)

gpu_iommu already has "power-domains =3D <&mmcc OXILICX_GDSC>;" in
Dmitry's patches, so it should already be on when required.

And oxilicx has set the parent to oxili(gx), so that one should also be
on then.

Then I'm thinking about gdsc flags but I don't see any reference in
downstream to any flag that should be different. I think I've seen
patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
sure...

Regards
Luca
