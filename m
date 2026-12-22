Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944099;
	b=frzD6UbOHCJglUH+9AU0zUbRpraDEQnzcGKq4qRuIkieBHmkGwHLdsp/Fv4P6I3YQK1j
	 jDXqbLXw5Cf/XJA7qGUzRIbe+ZkOcNDgKpnspp0JcsRO2j08BbLyPISqHdxPcXoCNKVG+
	 mUP+jIjGnbnYn6b4SM3zCzfdb5rr8FtU6EB0q0LbIFP2pE+EMEIav0pvfGZhiDRB+GPom
	 2DLwGxc68n0T+356otKu/ByjlUXLZFzVJoX4mtvvGRUoxvkO1i2Njh7wr3LkUpSWfNCND
	 zDBTnfznr+WGUVg7hHdGnMXsBgYU8ZDhfyRDPKcB7azPARLtemn8FJV3aKpJsgNsD0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
	b=cWPR1TZIeTFOijg+sLDcVbkumrby/vx52jku34d04r6OOWY30/qK7R8x5UsZADT1U9og
	 YFarxcddlBKgty5tCR784vYg2s1gssUnyDGNHYhJPlMsLwyGoBmtFar/Ra4EXS4pqM9hc
	 afdnq2QFaA9+wb+0uJSEDfD2KtDyatMwoA9gMKf8gFhpfPkV9fjMULSFoH1y+BJQw3uwp
	 +iHB8llFXaO/mlIn70+rq35U3qMWR4ejzajBH+Ew0+3CPwwgOVxozZayTzRnjKYqLV2bc
	 +S5eq6xQNLBs0Hw/jFyC4YKPoDOW8sC2lvdAL7wktn3zmWN2F1l/SIuIaUcTr1pJZNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="as/10FvB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FCA5606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 12:54:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FCA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=as/10FvB
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b92245c36dso1212977b3.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 04:54:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797944097; cv=none;
        d=google.com; s=arc-20260327;
        b=ewrE89PZt51iFlVEvqYAB8wTRM4AVMsHhlQqw1OZiQI8fdisD5TFoZMYmdFQ3zfxwN
         tAfmnSoHCLELZa9T29vq4BbDUKXo89UIdMur5IbTLxGNM2tS7Piw8x3AMvoS+frWiakg
         klj2dcZcEiQsn3vHMiGQFiMiVrkd+InvUZFgi+3xYz3xHapDpWBLK0qYtwh4xLUPoQ3Y
         nir+3e7oS7eHybKE+XI2PzsvVUXIH6+98q320c6m4uNx7ZogikdJXhX2UJP1LjVZeBDo
         cEYjJwdN3/LuIDXQjBRXmBeIrZsn0QLMyo2MAPEHTvIWEcrRiWLSc4JfXOUspsL5QNtS
         pfLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        fh=6LIdftzOXNhmV8aj4oXjFnx7xoWBXTjtdt9q+VvM3O8=;
        b=DKas8rQ/JbIiAfBm7VNJPz8lcqK1h6cpfk0N5M11xKEscvDoXVTQZUD66XjdEOpvb5
         zfCjX0sa3S7EA4yGkgfSa+cAQSU9FTyb/Ffs8WId5HXi+YbItbfdjNLum+pPKwRvZ+Uc
         e6XmjJEi14bQg7QEfhvrsEApvyHVE2kJMROtzbrpv+ZXYIom48jhXR2U1h52N2E3LZWj
         b0byBFPOPUyVn5p+ImZzFR+BWBWqwOGSIb7STYvv+JzO22TBHfnV77UO5etW522FmikB
         UYPmZBeXnkzbA7rPf/GiusTbSIRWvKYxhO5wLDdB4pq8/JV3h8b5VfpfmAJphffCJnXU
         GAmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944097; x=1798548897; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=as/10FvB1IfE8ElS59bEVaXJvTbNTf1S9lvSARQV66kNYVaobLfd7Sh5qQoO6MR11P
         V2EEktMFJaisVjNBBPhlGdoJQnq7VZGitDvd44/y4N4jGcvLAREKi7fT9fM/Y3XHBE/b
         pTH1ioKAho/st+PJtVRKcNUzmvUhJRzJC7XlZmzrXkOmtwm6aSJOifVPYH6eP4YSyUjA
         MFc72F73VwKOanuZrqEktHoGSHZwZgGIdID8UzttRDM66uhUmhzPL79RZ0q4R7SCZWpv
         9EvnMvcF3dt3fuD7/08d84ipP9ihFB+27XuN6ECvFI7LQLH2altL7icOPJ1wTvYDu+UA
         yC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944097; x=1798548897;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aTXTjmmDLcZlqLriTFqFMbaJMD3Vk+JGqsAnW4vCwa8=;
        b=tqc6s6mkupGMXwwUi18DwwUx2guSGZ/M+BupQh9B/4TjCZQQXkar1SbKTGohH4Z10I
         uCpwxyQmBRzy/o5hhD8+Zn8nuhI8mf1FGUf9QNAuA7/qmQpsj1v17/G/5PUtLORYAHRw
         T3lxyEx8JRjKJIU2wYU623RWlNfHnER9sSyfgeojuFjWxX2WT3plUkgxoFD/GxuTrTDj
         LLN/xBNnSPSpivIX+DZGe1ReA6FIpAzwP88Ws33zQ9+uSzKcDXfvbk3ElmAIwNF1zRgV
         q517RUvQbinYMhdrd/3Q7Ai2Z2pyaZr6XYE0TLSGpv+x36Sq6PoLm17e9xHhzEaQhUeE
         R3WA==
X-Forwarded-Encrypted: i=1; AL+hErHu83XpQDs9p1hdJhFlYO+lpjiIPPqgDZkWc8HO7V1sZcOogufVcenswdvq8E00yuUtpIILGsGBXj8VsOgO@vger.kernel.org
X-Gm-Message-State: AB4q+uEWFzQF1dRUd4MNWmKEXZxgyjUB5CZqDpjYowCzKydcdk3CSO8N
	sWmQlr3AksFNmcbYIR5KQVsdVtMZS7OjOd2Pp92PigcB7LhubIh+IvU3TZ0jebLXDIXgt8wmSna
	XhaU5G43ZtvkFfb8wAS5JVNqBl1fA+wU=
X-Gm-Gg: AZFdTZdcdUDatSQNYP9byhuYBhyHoGhZoyMweziJ9ysLjAEQ/phhMcGe07InjHsrMiw
	i/6FuzKqwxhyMqC6eKrFRWVEjq3S3p2OtG96vT9BHa+432JBLAkkijiVfirIjasKQa9GSqssoSy
	yN0w7VCMT3rnlwVIqb3wtEjxAQcnXHmJqMMXM5bmc7P6uvMO11xaUfscPP6DtKGTyxamaMEnyEC
	e7aCiSXl/ZDdAlSqFMse+5C2hWY9r5tgLw/DgMRuHNs8XQSqkSqcS3Igoq4X5Cxg7unKsg/7DwF
	8MOMg6sxMAhyxQG2IY0Fq/UyvkdSUKLU5Yhl8q/F0iC/9bj0EuGQaLVUPLX+uSjpsHq+wUAHZbx
	G/OSWZQd3aAYG02AfUtDVp0f3yOTi9iOntv0stct6bsM9kAhvWe/IUHN8TCa3mYjZXo+wqF6K6c
	jMEiGOeiF7ce4p2z9amP5L1ucAtQ3QBovDpmt/getOSDJfkjETgW5HFbot7bJUTFnRUeBtF3Fu
X-Received: by 2002:a05:690c:a211:20b0:8b8:ff13:ff with SMTP id
 00721157ae682-8b91938381emr4160307b3.44.1797944097243; Tue, 22 Dec 2026
 04:54:57 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201213534.343361-1-robimarko@gmail.com> <20261201213534.343361-3-robimarko@gmail.com>
 <0c3fef2d-8875-496c-9876-1643f1698b3e@oss.qualcomm.com> <CAOX2RU7FViZPh-W1-_+jWKCE7x9Xk_6ii9800JSWPSrOseRL0w@mail.gmail.com>
 <p4jxhr5ezmxi3lqtiof5txfzj2rt7xu5pmqlyeo7gjc5nrdkin@iionzgtkyeq6>
 <CAOX2RU7aPxV8zPUE3y4AVu6F5Bre0=m+ci=NtwcDbcvZJcY9YA@mail.gmail.com> <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
In-Reply-To: <yq3loa5seu5d7bmuykjhwwbgmm4msqyynz5vhtizeejvuefvsi@wursfkklnmst>
From: Robert Marko <robimarko@gmail.com>
Date: Tue, 22 Dec 2026 13:54:46 +0100
X-Gm-Features: Aa3M54o6L7Tg_WnHDoNclSKv0qXCKsIm3TgMcyEV1fzAxDsrtys2dnOjbjp5_04
Message-ID: <CAOX2RU4YwPFqGmCW+Hh3AS2V71L=PkeWMdmFQZb+LrGqe=JKVA@mail.gmail.com>
Subject: Re: [PATCH 2/7] pmdomain: qcom: add CPRv4 power domain driver
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org, 
	abelvesa@kernel.org, ilia.lin@kernel.org, rafael@kernel.org, 
	viresh.kumar@linaro.org, ulfh@kernel.org, lgirdwood@gmail.com, 
	broonie@kernel.org, angelogioacchino.delregno@somainline.org, 
	devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, 
	Konrad Dybcio <konrad.dybcio@linaro.org>
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 15:39, Dmitry Baryshkov
<dmitry.baryshkov@oss.qualcomm.com> wrote:
>
> On Mon, Dec 21, 2026 at 02:52:16PM +0100, Robert Marko wrote:
> > On Mon, 21 Dec 2026 at 14:47, Dmitry Baryshkov
> > <dmitry.baryshkov@oss.qualcomm.com> wrote:
> > >
> > > On Mon, Dec 21, 2026 at 01:12:10PM +0100, Robert Marko wrote:
> > > > On Mon, 21 Dec 2026 at 13:09, Konrad Dybcio
> > > > <konrad.dybcio@oss.qualcomm.com> wrote:
> > > > >
> > > > > On 12/1/26 10:34 PM, Robert Marko wrote:
> > > > > > From: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > >
> > > > > > Add a power domain driver for Qualcomm CPRv4 controllers. Read
> > > > > > calibration fuses, map OPPs to voltage corners, and handle CPR
> > > > > > interrupts to adjust the supply voltage. Expose the corners as power
> > > > > > domain performance states for CPU frequency scaling.
> > > > > >
> > > > > > Keep controller and SoC parameters in descriptors, including callbacks
> > > > > > for SoC-specific OPP selection and array power mux control.
> > > > > >
> > > > > > Based on the CPR3+ driver by AngeloGioacchino Del Regno and Konrad
> > > > > > Dybcio.
> > > > > >
> > > > > > [Konrad: rebase, a whole lot of cleanup/fixes]
> > > > > > [Robert: retain CPRv4, remove CPRh support, and adapt for IPQ APSS.]
> > > > > >
> > > > > > Link: https://lore.kernel.org/r/20240708-topic-cpr3h-v15-9-5bc8b8936489@linaro.org
> > > > > > Signed-off-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>
> > > > > > Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
> > > > > > Signed-off-by: Robert Marko <robimarko@gmail.com>
> > > > > > ---
> > > > >
> > > > > Dmitry picked this up in parallel - can you rebase IPQ support atop
> > > > > that?
> > > >
> > > > Hi, I saw the series, it should be possible to use that as a base
> > > > instead, but it's going to need to wait until after Christmas.
> > > > I am worried that it's going to stall again as it's quite a huge patch series.
> > >
> > > I need to take a look at your patches too. Maybe it would be easier to
> > > land yours first.
> >
> > Julius found a decent number of missing things that he fixed, I
> > planned to send it as v2, but then your series was sent, so I paused
> > that.
> > The tree that includes these latest patches is here if you are interested:
> > https://github.com/robimarko/linux/tree/qualcommax-next-20261211
> >
> > It also contains IPQ6018, which was planned to be sent after IPQ8074
> > CPR laid the foundation.
>
> I'd say, please at least proceed with v2 (at least). Mention cpr34h in
> the cover letter and let maintainers decide whether they prefer pulling
> a smaller series or a 70-patch beast (making it to work on several
> generations of the hardware and also for both GPU and CPU has its own
> price). I have a few comments regarding your patches (posting after this
> email).

Ok, I will prepare the v2 with the fixes for your comments and we will
see what happens.

Regards,
Robert
>
> --
> With best wishes
> Dmitry
