Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029893;
	b=BUlNXWXEVAdbDAFRCw9v5w9VeGWBtnSD75IGYZtcbYnQVE38Y+VGNhwLjCad2WBDxkAK
	 SkVV8lDxNG0krHB2ZXmjvvli5uL1PVK5NvDtteUuWz8AHIRclujiJVDGsEIHvOAwCa67c
	 rGHhXj18n3OVzXRPuWlUynEz251o7MGY+3QcNUbYpi9qHqca2GGpqgSwoIBN7ItUBXkGk
	 zDacEaB3QvN4AqiSl3Q328AT9LkQ1I8jqlIYEIz1RliJE1AjLGIAaEzaF6fdLBHdOPNs/
	 o4tqnGKy2OKu1VMqgfYNlXE6Dsv+qlte0Yi6dqQfwDc/76PKRib4MkOKo/5YuGB0ESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029893;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=;
	b=KdLLe56i3rRl4z/oqqd1B8dBDwnmOzWWtRXSZ31Mjxf9SoNKFv0FI6HiPdUtP1QnmE9h
	 v5exIXAeuMwX2PzVNk+LwrPULPRHejBW3BUKvpY3XkLc9ZCFAoEu4hqjzi4IzP+rF0gyS
	 cHzahZ9nkmdLcB85dHcaEZ86NcwQU0D/RHI+wlkvYAc0/mAutPOkgY5H1OGUxeETgdfqv
	 +oMp2y8F/YWgaFe75WEGxViox9G0c9G7Mo6G5+YJNU+iUQg7ZXR0zdM7Oqf70uJwnsnpr
	 UKMc3Vjx77uLadHGn+s33uMVUh78pze8fCjyi2epNXR8eZdBX2ReAT3Ki3oh0lIzxQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrdWes2M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fb3cytMC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BA7606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83BA7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JrdWes2M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fb3cytMC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7aho11461852
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:11:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=; b=JrdWes2MOllXLm19
	wrkACUzkxH0feFPtwD5+pxZD+ymrUizVM1mVMh4YkYqJXleg0xmjbNADpycdSn/7
	bjNSmZ3uhIwRvH/rW3glznvn/xyuXxRZVfRt4FherTrWGr6aN/6K5/CAQ6juCYdw
	QV22vfKQblCbUzf4yIAg2pRqQDiPGQM+0PX7CfdCXEX2+rYpYaWiTnmf5kV9RycL
	z7Fm9Jo90V4Dt3Ea5UaFpBHYijNtcuKEbXsW8EARkcr5xl6efHq0Nxar31yXHbac
	+I0G2Byacxo06krfWbuR30p9XcmUOJXBawTy2lsLohoqcdPX2uTVOluYnZz3yzdS
	/vWXYQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrcgg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 09:11:32 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so10228569eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 01:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029892; x=1796634692; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=;
        b=fb3cytMCS9bCQBLBY2TeZF8KMZHofXaWYTEplC6HY2aY3DZ2UWDJKM+CusgB1CnlkQ
         xBhsVX+ecQ7yQFHLxRjjmSP4RXb0EjFdePzo1FsLWRifenrQT+gpRX22yAVK4f978/yL
         ss6WU7r+40yBenAYFmgpBxllPYBaYgiealr4+SeM8+gf5aWIB7KrRFY62gnKS28zlfC5
         mMtKcvox3uiOcNljC4Sxy5Ha3l4gaCSn5q0tcAMZDyMCsDI5BEO9jH+N0e2ZuZOsjEt+
         G8YZgh7evbst8w8iyALiTFWW1F0epFYr8rCv240uXy6sOvNm5XFk6PGu3sXvhXcDqVN8
         H5Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029892; x=1796634692;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JBdu0ee2tmJfx5t3OA16RPpxsfswq4PIlcXwH6o5v+8=;
        b=C+CzPf/1RO8gF5jPpBXYtDrl4hBjdn3NwhisXOtiAn/JK7Pm23nFO8uAgWVTvIM1RP
         Lgdmixgy/TMBhkEBjMm4+zPeGvzFJXo/yUaEFgEaohY9aqpTrrHW+Yehd1R1DF7g7qLF
         55vnp0A2mfxPpCven4l+FancwXgAVQ4KCj0ubHYzT1Q38RK9uX183y648FjL8XZlKsvX
         phOYJbp9v79anTz7mZXssDXoPewwtM6spLzk9XnoG84AH1+aaD8khfrB4eCJjIW6DDOI
         R0v7/87jZIN5Oq6i2NvGaa0iS0CQAbhoVdtsDItDQv2csGgnW4aaasIE+cPziglJcbPK
         jidw==
X-Gm-Message-State: APuU4Z/4KhMmm9P+EYYhjJp+A5K3jgM6wOuKhFcYoNJeJVXmMBzeesbR
	81szrFpRFRvPm3PgVYOUt0pHBYvJpXMxrP+AGBryAfyHZ5MWY1QNbFbGQxXmFO15w5yBFQokyQ5
	VLgTpIRUgly1zvKvYR34jLaqUEYXg4mu1oSstFA+FUoklX8MXwBF5xzMJ98aGtSWHaJwv
X-Gm-Gg: AZFdTZfT1rSviVtC/32sQvyg7fTTKOC0L9BpRBSyhpnssdeJNalxfJmJGSJpv8c/PMA
	n5KXNJRp5ini1yYxiI3GgXbLHwjuhvGfnThR8xYdaJCQzNk1NYYZu82sX5raDr1BCO/nH/RCLi2
	gAZW/2/k+JTG6Bqin/KBTKCVIh+XUczQAHfoS8SjOb9ntSmeKfUSdBKuk9YtMXRa+uT9qX3k0AQ
	3TQjVV3ksJ/X25+s71VXvLywvFI6noh5X4CkFOQpWcWLuWSqkYflA+ftWmJbgWIdD/DoK441pHi
	uwq7eUbUybQByU7WLGyZbeAN6ErL4XiAjraiIz7uL9yW6zPobdtI7K1EFg78bO6EingEoXUKM+O
	WUxAzOxpFYOhQLIxJoMoucZUgNBykTdTbYANAHirrGo5IhlT9JRdiQ5mPcYwDjz/ivvW6I3wUvg
	TnNoI=
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr22756317eec.18.1796029891996;
        Mon, 30 Nov 2026 01:11:31 -0800 (PST)
X-Received: by 2002:a05:693c:87d2:10b0:386:b5a8:1c5b with SMTP id 5a478bee46e88-386b5a82496mr22756294eec.18.1796029891458;
        Mon, 30 Nov 2026 01:11:31 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm21530614eec.4.2026.11.30.01.11.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:11:31 -0800 (PST)
Message-ID: <154b04aa-8aa5-4110-b452-a5bb689471b8@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:41:23 +0530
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
Subject: Re: [PATCH v4 1/2] irqchip: irq-qcom-mpm: Register MPM with cpu_pm
 for RPM notification
To: Sneh Mankad <sneh.mankad@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Shawn Guo <shawn.guo@linaro.org>, Marc Zyngier <maz@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Will Deacon <will@kernel.org>,
        Anna-Maria Behnsen <anna-maria@linutronix.de>,
        Frederic Weisbecker <frederic@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261118-b4-shikra_lpm_addition-v4-0-46ee87e22576@oss.qualcomm.com>
 <20261118-b4-shikra_lpm_addition-v4-1-46ee87e22576@oss.qualcomm.com>
Content-Language: en-US
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
In-Reply-To: <20261118-b4-shikra_lpm_addition-v4-1-46ee87e22576@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX/eMdkVRoOn7q
 bv2nlY++RyZF7EAgSX7eL3kIRaYEMf37HquqBMU7lR1gnLj1Xe0BWieQA1gUDi+cFWACiqcNTKA
 SDeyc+m/g1hkbeKs8Vt95wkaL7oHTPM=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d3dc4 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=dHYe8hj7EUyGeaWijnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: rwfIWJ8ZBrYD3Hm9jMcvW8OWOtdW7hwU
X-Proofpoint-GUID: rwfIWJ8ZBrYD3Hm9jMcvW8OWOtdW7hwU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX7MQ69b4hzWr7
 6SjDt8gzsrwNGTTQByB7dHDqHOBbcvTgV50hRyKDaXSGY1IzPw6mw3wrAolkh40XZfptG7wibqt
 zTYLK0r5KnxtBHPt5dgMu7ofa5jbjAkjqBnI1iBOuNzsa+puOz3m8rc9+31KU6j47eSaH06VUeO
 CgxC/mhrMJjxo2LvY0mml8RFVemBT6Xdm2V3vf7zW3PN1H72vvFl0vgSN0T3Osgd5UahWmUNuF6
 NHlMitPTP+SGq0HzZhm4zjKcpEj3WFpservlrPxBy94PkzP4D+Q3kq2DgCcSMTxeM0Fqz2JQHHq
 +PDAHTv2p/sF9XMG7//13Ug68GnWU1pP8w0KrqlfAHRulg/BSAgmADGtGSzjLHY2hD9I8Bk5mEp
 TrlmAgDtlbhDpHEHHE35yeyXEucQJaZnF+YS9pJzOz+8ommSTztqxrypJ6Eo/fhYLrfOwuY/xUs
 TjPh4Z8XatmipuKYqPQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300036



On 18-11-2026 11:36, Sneh Mankad wrote:
> MPM irqchip needs to notify RPM (Resource Power Manager) processor to read
> the latest wake up capable interrupts when the CPU cluster is entering the
> deepest idle state. This is done by sending IPC interrupt to RPM and is
> implemented as .power_off() callback by registering MPM as parent power
> domain to CPU cluster.
>

[...]

> +
> +static int mpm_cpu_pm_callback(struct notifier_block *nfb, unsigned long action, void *v)
> +{
> +	struct qcom_mpm_priv *priv = container_of(nfb, struct qcom_mpm_priv, mpm_pm);
> +	int cpus_in_pm;
> +
> +	switch (action) {
> +	case CPU_PM_ENTER:


CPU's exit notification decrements cpus_in_pm without a matching entry, for the case when CPU is already in deeper idle
state when the register for CPU PM callback happens via MPM irqchip.

To avoid this, one possible way is to have additional cpus_entered_pm, to track. 

               cpumask_set_cpu(cpu, &priv->cpus_entered_pm);

> +		cpus_in_pm = atomic_inc_return(&priv->cpus_in_pm);
> +		/*
> +		 * NOTE: comments for num_online_cpus() point out that it's
> +		 * only a snapshot so we need to be careful. It should be OK
> +		 * for us to use, though.  It's important for us not to miss
> +		 * if we're the last CPU going down so it would only be a
> +		 * problem if a CPU went offline right after we did the check
> +		 * AND that CPU was not idle AND that CPU was the last non-idle
> +		 * CPU. That can't happen. CPUs would have to come out of idle
> +		 * before the CPU could go offline.
> +		 */
> +		if (cpus_in_pm < num_online_cpus())
> +			return NOTIFY_OK;
> +		break;
> +	case CPU_PM_ENTER_FAILED:
> +	case CPU_PM_EXIT:
> +		atomic_dec(&priv->cpus_in_pm);
> +		return NOTIFY_OK;
Decrement only if enter has tracked the CPU.

               /* A CPU may have entered idle before notifier registration. */
               if (cpumask_test_and_clear_cpu(cpu, &priv->cpus_entered_pm))
                       atomic_dec(&priv->cpus_in_pm);

Thanks,
Maulik
