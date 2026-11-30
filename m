Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015960;
	b=h216urocwnSxe0cV0xZ3zUI55nX2wemy0WqgaZiTA78ju1QYP8ZBMHGxOJWg69f6kwup
	 giGN8oxBjI6V1L5LzMUZN44r6VAbUqK81VS0lWiBAwGrCm+uddxXYGBfSs5GN1Cd/HJZu
	 TdiOZ4PzsaBcH1X1lrwvyveloITZLf2bwc0Fr7lzk0vTx1FPmwg4QSEryx3ZBNt5rxa7T
	 cw8Zm6IkM4RQv9obl5k4zgZDVk4hJUl+O6OcPaaVPTvpW97ijDTyZOuEprS5j2G23+lod
	 zQGfkz1WTrjIic6qRz7VsO/mqChIYJ4jlwvQC1+UFkphH6WvsPfst5Ov5lu35pbw+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015960;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=;
	b=pCJKtWqkKXQLy3dIC5WhVI+V2OsnW2Qsv/pWkPVshSO3pnLaJfd0AJeSR0mHAo9/qfkT
	 ACjPIfhtNM2MikGr2rlUvyVfc1I7uT9MEXw3MqeqiyjX1Be2pbpgjiVzEdrkkR+EUJfOy
	 Zeo5MwzcctaH07JL1h/rjDePz4BRQmq7vICZRQZYTdGN9jsLkyx9dniq/RfdQSgY/jeg2
	 KBZmRUYGIyPFT2EUUrfiaUPdWHFdU2kkmPB0IWkZ+fTM5m0nn++g7fAiFtJ0qNGroqcbf
	 z9U5MnVFfP4hpZngM+gQqiQ+sVBocxJPD6Lus68i3Z3DgN5eRVpZ72pOV74lanicCOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WZESqb5/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNg6LhHY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80164606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:19:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80164606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WZESqb5/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bNg6LhHY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GTFv008241
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:19:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=; b=WZESqb5/mhXatzZV
	3fXMNw6igXIpyVUBBMzTT3H2cMRI2wGxX0pz6NBUm4W7oQlowIirQoqG8PggCFs6
	v9Ymqp1+Rx1okfY9IJORBVUW1FFfRI+6Rc/KGFh8GeZI5M7nj0lSWJ/950rxyDS3
	GR50CEz8JFsE36VNFbaYxHrKinGis9bF1FllKHsQZ46h8A5GGf2JlxrackKJrFuR
	eGSzAqbzXhR75+1MbSOK54ZMEFieBE5OAb7N09sRai+IqZwmR37TxMjYlD+Xv2Bs
	eHiyGIokQIdEGvNLpmA7xS7hSXdms3iHPegUy1C7MG3dcyYhtUXPUvmZDwNzmGdG
	Sh5M+g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r4jcku5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:19:19 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so11210075eec.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 29 Nov 2026 21:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015959; x=1796620759; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=;
        b=bNg6LhHYFOvLqtq9JGilZtZMjTG1gTFSTnvfcoSQXD22ZNzYi7mS34oDtOOv+1IlCl
         WmNoTw+AAoCjUNmErZmNq05loPQM/7i/ZciRNPzVdotrMTp0qtNYbSM4QoJ47Jss6TUv
         17DZPC37wpXHqxBfHy3mE/BJW4o4EETIZr3GE2JujBK9suQ7HM5oIRzETlfLFLPnwSL+
         XNaKITeY9MGcHnGfijcCZJzU1C4kvSyec26eDIWODgLAV01hPlEnNsD5R64jvZj+3eJC
         kT+qf0V6meUZJBs+/w1TYMRUlpHoMDMVgbb486TF3ESz8eTKKbqtknxJsbDjf4CB8lUL
         ER6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015959; x=1796620759;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/r+7v5K6N5iplEPL+XXHcvK/Nysea8fLqG4OLhxHUo=;
        b=wEU2TrDZM8y6oJQeAqUXu3OONg16AXggfQYz6gfXsFkD52HiUPGuMqyIftx96Eg5LG
         AZRQsBFUYzFbJhKEi59wkkfIa1Oz0SNQMgoafX9cJDceQdSzx+1gwXUWj5UVC9ICp2S7
         +POBTVMNt+f2GOJTqOZMAV52LAonIU2S84IKQEG1rRa8e5YrTeMzItQCxBqI6OmU4Qbc
         72/zCbjG8/60RrluSpe2dfX3aHf4m1Hpo8SNOgt0nc/oEnKp10x1pIiDLi1qMC7Ahroe
         qMNTiU9COmKGasFiS52NlgDIMPDHJ33F1tdeW8RbRcqRAMDD0C+7qu97jZyU382haojS
         Uvgw==
X-Gm-Message-State: APuU4Z/Tru1TF5DTbe0BFaYPbKUNEbdVuipZldQHbsj/OUwzTWtNBwb1
	MCEWAv9MMXFliAw6jG47+uKLaXUfZIzmCiufD9Dfp4OWPQVnqCHBrBWzpXEfwbY+nouEcu37VqU
	aVaS9fMNZM5KMyJLuRvP1DInXO+8eg64vHyKIZPO6NbDWJFzysRrEAA94rB7M4e7TLNdw
X-Gm-Gg: AZFdTZet6AU23nVihaSNu4icplTpwxqkjjRf/iXQlR0LYVV8g/1PMl/WMgpo0s9kHRJ
	KuqfyxcBVBy7C56An5pkZpyGreIwGn9DwLJ2aWecFQgwiepzeP8LjEI/ui90VPK0+EXuMjb1Pz7
	OufwDGxOa/JBzcZgDAm6tux40X9vg0+GTiDq6rVIxuDLwQwTkK/Z/2nFX5N/1VIBAEXg7dqEMIF
	NvAZyh1QI1nlzp5jEbzupk+KpDkhtFKUtsouFv1OWlUrPyNjuwsK0o8+JedJyRjh0YWJAxSenY/
	mVa5SOgLavwXSyBS4bnnfw/HQgLtF2LypRdgt5fzsdrdUOapXekOqINBAfgNZ2xnytAi6g/LjkS
	9aF1spdWgdSwQBIEbEvO3jEsTL9JJYGYsl6De6gjzMjTickBoPLWWDsnVdLu7UyjPp5V+5/SEJq
	mGXXI=
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr31021207eec.28.1796015958907;
        Sun, 29 Nov 2026 21:19:18 -0800 (PST)
X-Received: by 2002:a05:7301:fc18:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-38570f27031mr31021197eec.28.1796015958413;
        Sun, 29 Nov 2026 21:19:18 -0800 (PST)
Received: from [10.217.198.242] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm16882269eec.4.2026.11.29.21.19.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 21:19:18 -0800 (PST)
Message-ID: <ee89da6e-7705-488e-b3c3-edd114bc0eed@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:13 +0530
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
From: Maulik Shah <maulik.shah@oss.qualcomm.com>
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: Write the sleep and wake sets again
 after hibernation
To: Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: D646ySYnuAh7SGD542POYJsk3frx_JyB
X-Proofpoint-GUID: D646ySYnuAh7SGD542POYJsk3frx_JyB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX6n0po9EdjvDr
 eJeABkq4C8Tzg3944mz2H6PJbuZfR2rfqcl47tmIq+E80jfpJrwyU6Cf7PR25t8vcrbvEC+4X5r
 E9FYBYwCcIN6n2EtERXhwmZGRnKrL3FLIudZQJAFdDOLt9yGF4q8eA0M8Y5furfMKqk6ZAHhiR3
 d1BfvXP59HvbkKGgZLJ0y5OwThwZTGOaSdezyXSF0yH41Am082wdsNaoirQHvYhZq25YuOO5Mnd
 y2OxakpJhbSuiJ+nwtOWx6ZwlNu1D8yYYcjOpXgdufehhzxgAJhqIu4yu2xLfjy4iUNctaTEim1
 Oq5BH2nf26riZ5yI5fJRD/rTCezLOtIQzKwjqzImF9CE4EFeOCAz5boT0ZQ0ubisvF7wF+nSk9Q
 0BKAplgDxBu0sFu/d+74WWHu6xHa5AcVAzqFY8b5lr8x/i0V4qu7jw+SONHwNKIo22TkbVXoxkm
 9u4Jo0aQytE2npKgY8Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfXxTDHqTIls4es
 lRGzh4aP5atmPirXrOSPHgxGPF7kxplKETUCul6wATwfgwKGCgORk/5s9Iuno93mnQ0OYYwucgl
 bXV9L0yz/j6xQ3Y/AHlh9v0ZBd/yP64=
X-Authority-Analysis: v=2.4 cv=Mdr5KJ/f c=1 sm=1 tr=0 ts=6b0d0757 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=m31sZWLJtHgB2Na1slkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 malwarescore=0 clxscore=1015
 priorityscore=1501 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300020



On 20-11-2026 20:38, Abel Vesa wrote:
> +/*
> + * A hibernation image is restored by another kernel, which filled the sleep
> + * and wake TCSes with its own votes. Our cache still says they hold ours, so
> + * rpmh_flush() would never write them again and the next power collapse would
> + * use what the other kernel left behind. Write them again before that.
> + */
> +static int rpmh_rsc_restore_early(struct device *dev)
> +{
> +	struct rsc_drv *drv = dev_get_drvdata(dev);
> +	unsigned long flags;
> +
> +	spin_lock_irqsave(&drv->client.cache_lock, flags);
> +	drv->client.dirty = true;
> +	spin_unlock_irqrestore(&drv->client.cache_lock, flags);
> +
> +	return 0;
> +}
> +
> +static const struct dev_pm_ops rpmh_rsc_pm_ops = {
> +	.restore_early = pm_sleep_ptr(rpmh_rsc_restore_early),
> +};

Its very likely that client would have already send a new/updated vote before the restore_early phase,
for example, PCIe maps its .restore_noirq same as .resume_noirq,

qcom_pcie_resume_noirq()   → icc_enable()    → qcom_icc_set()    → qcom_icc_bcm_voter_commit()    → rpmh_invalidate()
would have updated dirty cache flag. So this callback be needed to be moved to .restore_noirq stage or even before actual voting re-starts
or the idle low power mode happens.

For the RSCs using the CPU PM notifier fallback (not using power-domains property), When the saved image resumes
cpuidle gets enabled in syscore stage.

syscore_resume() => pm_sleep_enable_secondary_cpus() => cpuidle_resume(),

If all CPUs enter idle while device restoration is pending, the last CPU can therefore reach rpmh_rsc_cpu_pm_callback()
and rpmh_flush() while the restored dirty flag is still false.

so need to re-set this dirty flag in the syscore ops, resume callback.

Thanks,
Maulik
