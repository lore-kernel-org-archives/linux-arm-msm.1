Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498589;
	b=pg6Dkn/H4Zf07eMPRDaVrSZfVSESASk44cl9qftR1+Ct8RNqxTlC+v/DrKDIbgOS+JYR
	 1xHuV/wK1Nr3gzORv627Cl2z3zwOqbvEPz+X6M/6ROiH03GowGVTkFc7WsMKpdhPb7uqf
	 EnKZwRbbg81/mFiPjzRxHxcV4yEfUPUWDLpikIiPNGaxCQlmVXRnl6tm0IAGDfrg06v0t
	 FMVQQjHWB2N4pTAEPY3zfXZx6MotLfjecssgYVAhLwXxjDqnaWXU2lJ3YvrdyectrCFOU
	 VncBa5b30Iq6d9jJMlJJ0ShpmKPrV1IcWePMl6hWV3QUX9OeZVH61s0qQ3/rGQm5lrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498589;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zqgseH2Gui/kQfRAoIwScpeJxQtBWHcwFIQi2SP8or0=;
	b=jWLUu+GGbByUU+GgQYbgwpwxrDr3OiFTtRA6CZbLwh/RVTduQTfiNOwcTbO4FfqOTdjs
	 pn70ueU8pHDK27scPVo2/6fNZTSlQafKttl0KMvRVKwKqhjuWfXfcAdPhJ0ngM3yQU0cv
	 akKKngh2OeZkPk20i7QV1bVyBq29Mz2b3uMKhqF7FCjiXqW0j4KzIdhnb9JM3pbghv8R2
	 e+wzXoAk6q8+Bz+BAFZ30yGemFU7ldZOAufOUXy92rO8JbRzqNeOQshyjgZlZYKk46Oae
	 8/x64q0RKue9OKGnLUwosU3ojqjUDdQ1eyoQ3uRqB6FDxK1ptCsne5XKICXQpPJYk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZIBpqs1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5n9OwPB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D87606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:09:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EZIBpqs1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K5n9OwPB
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c43U2395560
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zqgseH2Gui/kQfRAoIwScpeJ
	xQtBWHcwFIQi2SP8or0=; b=EZIBpqs1hYWWRkRYqjkl48kwx9ySf6gz3gzBe8TZ
	S8has+Dx33FPsNko4IcoSQSSdp7tD/Cfhz10DAdQkSpnxN3m6kAUWeifYtYhn9eW
	RwwQNjn0Ov9+iCseoPz25SkjMEcojBhYV/HK+1brfeCrpQV8LTwRU9NaRhishg6Q
	zNmVj7yXYfxTPfX38kvKdP9BRP5TOCrJCvrzAwfOpyAVumgvjnNLg9zu58ncVwgT
	o7U3vf5xcNY4zwi6g/pgjJAiHJzaAU8U7c6r0XL597y3pyqlVPQsAG1/IAcBhxcd
	yJT93nqsrLdzRdt3+seCwUbDC4t3IzVKeKbuN41xCie2gg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxkge0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:09:48 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9493e89d4f9so88945685a.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498588; x=1798103388; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zqgseH2Gui/kQfRAoIwScpeJxQtBWHcwFIQi2SP8or0=;
        b=K5n9OwPB4eJb5REU43AGsZXNW6/Oh/PtZ6uAkm0DitzGQZJYoBuIeIvinw3SFbJ7Os
         PF+HeFkZCEE0egTupQBrHwOO8o1W5mYPmAaxFa5/Sd941GXWIr8KE9UppIM1g0iujrWi
         gkZSzJaX/2WzxxyQjBGyPxTN8qqkmDig5458Iep3yBBL2iAmACaBnTf6ZA4j1Jl+HAPw
         04+/k+k5+fM4TQMLq4TuysDVXvTHaxQJSAjMHaypIS6pBsmEAZeIoNaMhsHcfkYAxn0/
         34k4xdjwkRVLSzvW0OEp1PxO/qFaQ4wZAVMWtcZCfgTjOZnd3nlPY1bA9mwct1l0rfmQ
         2AxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498588; x=1798103388;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqgseH2Gui/kQfRAoIwScpeJxQtBWHcwFIQi2SP8or0=;
        b=FkRUJAaq4Kyw8+cwwmm+d2AG3c21OMnlZJAG6Jwn5ysooQhU0AxnCvdC1AVpp3Whnx
         zIW9i1WALLRsLbXB5Y85YaRxYdXJUWA+nXC3ruFIuJgFVd6M3ttqcuARG0H8Hopsq4Kt
         7+tccR4O5Mke0TUugL5ljDRQxKapVM3BMICS1UZgqYnotxeo68Oei0hORQAqHA5hYg84
         /B+2/htj2xTRjIRvp4eX0bWMOjBaUNfjdMwfwVHfeKm85OhLvo6dMOiu62h/QHDoxsTA
         7FxlfgO4ML5Nv6I1x1KVls3xJThfzxXT3OzOSKgUUBKRowbnGIWAxV/Ls+QmVht0bWY7
         QcQA==
X-Forwarded-Encrypted: i=1; AL+hErH0rMLd0uSKrXDZKPtCBnh+VJOqbeosyGdUnsT6qAR8rjbx2kK48KD/xNa+JyuX+P8dPLXfHU2xHLQwOaY+@vger.kernel.org
X-Gm-Message-State: AB4q+uGqmJa2qzbIiwKpOgNp2aHA+68NolVk2BoAGbossqU8cVVwNh2J
	Wk6cTlFrBIvFLtI76kC+KdXzjyqWaIKzwXOMCHy9lSniHhwbPQjPhepTSZcTY+sVU7NMzd+JG70
	BWV5TjFxlOPeCasw80xVNcKgMjCjnet/rPCdm4SGF5WKKY32P/Y1Pb3EqGAXFvbvd/7/R
X-Gm-Gg: AZFdTZcAnJ2AY5cyIck+uzCxAQ/wfDmZ1g07QJeLPYF5R8lxboblhTgUqBm9hdg0bpS
	T2TD/u8raX4OKrJOLgFd4sn0fHEzT2nNkK0jDPxbRcyWPETKiV0ByS+vGUzLokbwxb73RAFe7N+
	CO7bMuoLzepM3LJHhsW2qWcpVML7oMLBtEmSGzBL2bwRef2ziDLVVfcpXUR28+oWOqUMy2JmiKY
	rIkt7pVuPNwpf8s3QyZoZzCmnIN4qIdXgYK/LqQvtsYFxTF634NJlBcmO0HyVz1JqjRKKAMQRpO
	Z40f2o3gsMsViW3clHalFLhcjIt+iO7BSuqB1nSw+e6C1xYXsbhBM8JBOOlMyZV53zFetM/mEBf
	3WWHxbXQa90nSCKkIvORG8LfNruZgODJ/v9Gm0ZBhvZqbM5VuR+WMP2bbOTXaOAt+q2w5vzoPJG
	8=
X-Received: by 2002:a05:620a:5396:10b0:94c:9c7b:914 with SMTP id af79cd13be357-94f11d04f0amr134058885a.13.1797498587350;
        Thu, 17 Dec 2026 01:09:47 -0800 (PST)
X-Received: by 2002:a05:620a:5396:10b0:94c:9c7b:914 with SMTP id af79cd13be357-94f11d04f0amr134055285a.13.1797498586660;
        Thu, 17 Dec 2026 01:09:46 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e75a6sm10607324f8f.52.2026.12.17.01.09.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:09:45 -0800 (PST)
Date: Thu, 17 Dec 2026 11:09:44 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: David Heidelberg <david@ixit.cz>
Cc: Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC] spmi: pmic-arb: Clear stale unmapped arbiter IRQs
 before enabling APID
Message-ID: <5hwoox5fq53fikrc337ikkgtqtfxah7ni4uc66clsrrffvj5jo@cwurkplban3m>
References: <20261217-b4-spmi-pmic-arb-clear-stale-v1-1-b8a2b01e0b4b@ixit.cz>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-b4-spmi-pmic-arb-clear-stale-v1-1-b8a2b01e0b4b@ixit.cz>
X-Proofpoint-GUID: i5wTB9S23I-i9OmhI3ymLXSGUDrAGr5G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX01fI+tTqTtcb
 2pIP/tguYprkQUZ8Jym8vc4ISiDRDbnx4QujsffwzjvrkURElISdklrVsQ1VhVQ8IRXVme+TI+H
 X2nw/ph6s2qVf2p7b5zp47HVnuuBkaA=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23a6dc cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gp09qcMEkPnwiCBtSC4A:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX0/l+puNuN0tV
 q8Io1JXxwf5ezYXJOYgfeuGHycwhNQk0urcdK34UzZOTjEuJBT9sQfFRduC05gfiQXiI0qKo5H9
 7ZHQ+ELs5JAOYAxRqsK9LslQz4xOzTGBzBwaTk+7Qk5NiC75L/Gdd+j3g1xE9FkCMjTPEcYypWh
 IjRKuCOKer6/0W18Q7gRt5qVL1wHL7UM0TFxDROg8bSGxLO+J/+vKtUAwTpXRJuubGYeIuaaqNI
 hwmSz6ZWJKwryATEFZUu94axrA0KGiMgfpu+BA4c3iOxF4WZqbd6K1jrtETVwuuH6m7UI9sQewh
 N/ugxnB/8WwYO1w+8fnEwFdzPl26CuvFc/WMBTGvg+xFcij3kKKLnlhAdGYG71LVqwXI0uxU4py
 Bm6u03pHybgLr3A9ci3nFE9fQhfXYqFJrkxFc2cUx25qWe4VIJ36baVQITq910iIqN0xtB9xB7m
 GlerSXUJPbnfhxEpGTg==
X-Proofpoint-ORIG-GUID: i5wTB9S23I-i9OmhI3ymLXSGUDrAGr5G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170036

On 26-12-17 01:57:47, David Heidelberg wrote:
> The SPMI PMIC arbiter enables interrupt accumulation (ACC_ENABLE) per
> peripheral (APID) rather than per individual IRQ line, while IRQ_STATUS
> holds 8 latched interrupt bits independently of the PMIC peripheral's
> own LATCHED_STS register.
> 
> Because qpnpint_irq_domain_activate() only clears the requested bit in
> the PMIC and never clears the arbiter's IRQ_STATUS, unmasking any IRQ on
> that APID sets ACC_ENABLE and immediately raises the parent chained IRQ
> for those stale unmapped bits, triggering cleanup_irq() and
> handle_bad_irq() (bad_chained_irq).
> 
> Clear the activated IRQ bit and any stale unmapped IRQ_STATUS bits for
> the APID in qpnpint_irq_domain_activate(), and clear any remaining
> unmapped IRQ_STATUS bits before setting ACC_ENABLE on the 0 -> 1
> transition in qpnpint_irq_unmask(). Only bits with no mapping in
> bus->domain are cleared, leaving mapped IRQs untouched and preserving
> the cleanup_irq() behavior introduced by commit b6c176172119 ("spmi:
> pmic-arb: do not ack and clear peripheral interrupts in cleanup_irq").

This contradicts the code: activate() now also clears the arbiter bit of
the IRQ being activated, which is mapped. Please describe that (it drops
an edge latched before request_irq()), and say what the user-visible
impact is (the bad_chained_irq dump at boot). The log below the cut
belongs in the commit message, trimmed.

[...]

> +static void qpnpint_clear_unmapped_irqs(struct spmi_pmic_arb_bus *bus, u16 apid)
> +{

[...]

> +
> +	status = readl_relaxed(ver_ops->irq_status(bus, apid)) & 0xFF;
> +	while (status) {
> +		id = (ffs(status) - 1) & FIELD_MAX(HWIRQ_IRQID_MASK);

The FIELD_MAX() mask is redundant after the & 0xFF. Also, this only touches
arbiter registers, so the qpnpint_ prefix is misleading; pmic_arb_ or
something next to cleanup_irq() would fit better.

[...]

> -	writel_relaxed(SPMI_PIC_ACC_ENABLE_BIT,
> -			ver_ops->acc_enable(bus, apid));
> +	if (!(readl_relaxed(ver_ops->acc_enable(bus, apid)) &
> +	      SPMI_PIC_ACC_ENABLE_BIT)) {
> +		raw_spin_lock_irqsave(&bus->lock, flags);
> +		if (!(readl_relaxed(ver_ops->acc_enable(bus, apid)) &
> +		      SPMI_PIC_ACC_ENABLE_BIT)) {
> +			qpnpint_clear_unmapped_irqs(bus, apid);
> +			writel_relaxed(SPMI_PIC_ACC_ENABLE_BIT,
> +				       ver_ops->acc_enable(bus, apid));
> +		}
> +		raw_spin_unlock_irqrestore(&bus->lock, flags);
> +	}

Is this needed at all? activate() always runs before the first unmask
(request_irq() and the hibernation restore path both do that), and it
already clears the unmapped bits. The driver never clears ACC_ENABLE, so
the 0 -> 1 transition only happens right after activate().

Also, bus->lock serializes the SPMI command channel, not ACC_ENABLE, and
the clear is W1C and idempotent, so the lock and the double check buy
nothing. Please drop this hunk and keep the clearing in activate() only.

[...]

>  	qpnpint_spmi_write(d, QPNPINT_REG_LATCHED_CLR, &buf, 1);
> +	writel_relaxed(buf, pmic_arb->ver_ops->irq_clear(bus, apid));
> +	qpnpint_clear_unmapped_irqs(bus, apid);
>  

Two writes to IRQ_CLEAR back to back. Fold BIT(irq) into the mask the
helper computes and write once.
