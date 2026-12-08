Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721085;
	b=g7AVxUEQavBy06ooDDHw/5E1tH1vDIkN/5P/ZqYuCM4H8NC7xFqwAxhIr8ADyxHLZJ+i
	 sKAhJkzMNuzysG5XRCfQvQdZqKx9J/oQWuvWIQ8hNTZax/uUZElzY1RAgsZSzRmBpXaoO
	 u691vFFjbpX/93uqsqiRmbwkgXWBQcvCob4iMEAqEDlNL3SlAqDfa8sXTxBJ/lLslXDkg
	 25GFTUurHWXf0PlOMF7lF1aKsgDPML1NacEg3ZAmMSE7vWjyTEhuKv2HQVxilBV+k7kra
	 G6U2Xvl2tDpr/6GS4QYj86cfANXYRb6DQ+ZttneFCvGpFSi8MdERQjVNwkYm+Hxkp9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721085;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=;
	b=TNRg3QcjEXuOMQlNqALY/qUokeSpb40bN4ReqwRxdzAppcVeKG/+5yY62vTQr+QzPqnD
	 mcQgWzBWrV098gmLx21uJ4pbuiDE1wnG0uSXNT8k90HOXFTiL6o5QazTakLhaezcT4MK1
	 thaOJgxslSBKl7bqabYJlM4PJ13z9nvZIr9oxiahqb1L1VpCNCWDi6Y8Mh7tFqiLdsTw0
	 WPw50HeBnJ/hgwZvEH+ajRZKM9GlDqUirJip1eVhHKZSocrA/YS/UtkOFf7p7erWsftdl
	 EYChgXOmOJpET+A46QY/nW/TnISKYmLKQoWEvhwzOFFEsAFsjUpfRL0zUZEPB4JLIeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7ww5hFO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVhBGr3q;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E8D606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 09:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E8D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C7ww5hFO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jVhBGr3q
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8644Xk4098315
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 09:11:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=; b=C7ww5hFOTfRrxGLm
	W3L2rKvm+Z8TxPVlKmIoYO0Lv9yV5YL/V6quxTM/SPvkwqFhdLNHKFntTq6CIZ4C
	CCU64OiVGSkjZQ114AA19QlkllvwrdUVqOjbSiTuQzuKzgYEkPoUTNXeMl6yo9gW
	lBkSyLo0AUvTkO+tDAUf5XdAt8wDzql6OcNGjk1PAqDHwPQ/aXNvXpP3xGFcxFrf
	6i5ZGOXbBYd0wIAIJWbHC+H0172YwWEtOHXdDIfbyjemORAN/lI/e7ih9nUw1k54
	0PopGuIMIjATYt5NQoRhBQVRlQ8oFS8delC3C5mGcchnA4/rr0jAM5FcyBb13wE4
	bpdNDQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fj7uj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 09:11:24 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01d5f4d19so1085248e0c.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 01:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796721083; x=1797325883; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=;
        b=jVhBGr3qMh3A2i3sGhG7cAJlzdsVTKz0e3HGgndu/iV9i+1m6eFPpQPB1moWrEEv18
         EQX6yMimcrxvPe+ZFRLiJDTWx86sRP6Pj9JO83UbaoGsoZqVNdZ41DK4D40NsetCpN3J
         GWCoRQpbxSSFts+0YdAi1k33CSwgKHTmDqDoA43tHuYgEfNh/EV8Jtt5hj90VqxBwUxd
         CG52i3Ciyq2+plYzTqLwwrSa5HZXS5w2XIZSEUUhT5WsV+S172NViyAgePLJBlYgGmI6
         JMvSRk076Zpu8Uqkes4qD3IXqQqcnlzSBHUa+27PvApQihg8IzGNBvPrZDpGSmT3ZZZZ
         VeZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721083; x=1797325883;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tUrIRfn7dTp78EEPhNAKrGAHpBnmUNuIP4C9bKmSNe4=;
        b=Eui438+gl7a6DoIZd3Dj9XmHJo2IUP9XyT1T+ZRVol7yrg+g+XvME9MXg6SU13CgAN
         4oIlXDUqx0hyWBt+/M6aQ6fhSHrkUHI4b1qwmtWp6qDUYpp3VuAEN5rKUakFCYRsMwLp
         ypj2gfTIIf6gf2YsrDnvtp8OISElyANuC8559Cdg4wxexDNSVlaorBdk7soT94qx9HRJ
         iDSImhzKwSdraT4C5ZYQxfJ2sClnECTsK4s7bKTak0dkGIpxduYQfTBbFN3KH+sj2vJV
         +tj1C3DAzyB8FzXrzQ+4+fr4edhQWXmY8isLxz3yfdON91Xd+hQ0bMVlBocauW7tUaQ8
         dJIg==
X-Forwarded-Encrypted: i=1; AL+hErE1tikvF0CW6T8/eysV3pWx0369s7L0U5CC25SrQRhDthdwEwLIq9iTXMlOnT2BtYqfZf4NFDhfsIaxKd3I@vger.kernel.org
X-Gm-Message-State: AB4q+uH5av/5C1uRh00kTX+X3oGRLUBJ5hPzm0KgIetZxJmOKHhfb2GV
	l7wdgtpKevDJuiOWcCV5JM8FKXIbrpRRUaO8wcCvJVXB7sOoplVtVvL7aWp0wX/NCnurYQ8VBjk
	JOdCk25imBlWCP6OM7Eb0LerauqHwo1baZRld18IXKTMJevNsL5ZwJY0GXiBa13Rh4LLU
X-Gm-Gg: AZFdTZc3f9FJxaNSUsW9K+KVdbMSZMdhTqgHExjTzuh/fvv7cah+SlRFOx4whlbRnVW
	LXam+X/T9bXhKD3+4tJWJfBgkh7d57jE5LQ8OBso0Fi1zMnOhIM4rb5KoXdlrx54fRR1JYzbsTB
	AieBgcl96nzJvtp6QlnpQeY6fldfb7yH2ldg2Q1eJCTvgfikbhxqJ3Y7eX6X5NAF1t0hFxvH+23
	3wBexDA1WGBnXmETwO+NSA8M0eQH1oDvuf/EBFmBd15yZJl8kVLMdeLWb3hVKzvFy/reHahqPJD
	DFpavjn9UdFqrOxDnNQ0pbySpmTSPy78KNt1xgdFmx59oWhd0iFe63yv0CHZkUKniIXrcEZWuNE
	fK9zZPH/68ojCAr7bxQ/Bh92oV8Gpz5kw2HmQIhefCcCKsiz4Ko+wmdsyU+Yt
X-Received: by 2002:a05:6102:26c2:b0:7db:c46:20e2 with SMTP id ada2fe7eead31-7db0c4623b0mr8020515137.21.1796721083088;
        Tue, 08 Dec 2026 01:11:23 -0800 (PST)
X-Received: by 2002:a05:6102:26c2:b0:7db:c46:20e2 with SMTP id ada2fe7eead31-7db0c4623b0mr8020489137.21.1796721082436;
        Tue, 08 Dec 2026 01:11:22 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f3635csm29817402f8f.26.2026.12.08.01.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:11:21 -0800 (PST)
Date: Tue, 8 Dec 2026 11:11:20 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Maulik Shah <maulik.shah@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: Write the sleep and wake sets again
 after hibernation
Message-ID: <kf7shfcemqngl3qmpzzemg7ts6d4fjnnldae2bqbuszy2zhjbg@nx6ov26otdbb>
References: <20261120-soc-qcom-rpmh-rsc-restore-hibernation-v1-1-3ffd45c9c55a@oss.qualcomm.com>
 <ee89da6e-7705-488e-b3c3-edd114bc0eed@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ee89da6e-7705-488e-b3c3-edd114bc0eed@oss.qualcomm.com>
X-Proofpoint-GUID: kKTcIUk6ui68r9ABiY8_1XCgPISkLGLH
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b17c9bc cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=4m8YmaTEpfQyUPTjQFMA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4M5X2xKt7qLN
 u1pnQTpm/34w1OYW5nduY61+EjXBHObta1o/A7H2jQe29BWddni8OuVxto7Y5DwrRN/6r8ozJcn
 UkPEJNm9JldgOIOPhJyd9oj35RWhDPI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4bcHIu9dB/XC
 CDNIAeSdrR5aM8+REErNSltHqZ8maX8RgK22olIKwdizt+yEmX7wn7MqTtP3OFQfQcsddXzye6A
 XoiaBLDQY91BYr9Wo0c3jfv9fVakkON3/hJFGEfpe9UYxf3BX6JgVnOKwvR4P9AM4Gahb/3TpzS
 75r6O/Ry3cKyiiLOYKWIdMxa5vcX867h/5zloscsdN+XRhLgwW7/kDXJxBV0JFmkNtorMG1EngA
 fnlEpZrvPHpRhJ+EnVHSRqVtD5lr5opoh4FxWwONYI3AR1Sb5O7FyUUzflwlS3HuXg1TSlHXuX4
 20+ibrPVt4th7JriYQ0+JvW//dechUUP9t9TCd2VFQDHcPpOad4H+XgErcqyk99X33NBzB0RE6J
 UY2d+RXBU5D0jRjmILHvqeu9212Bqej8yip91ficGORA16In9ItGEz5ywqGVGKbmFq2TtY8s35K
 /k2WRFQ2EdUIAQVr9Yw==
X-Proofpoint-ORIG-GUID: kKTcIUk6ui68r9ABiY8_1XCgPISkLGLH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On 26-11-30 10:49:13, Maulik Shah wrote:
> 
> 
> On 20-11-2026 20:38, Abel Vesa wrote:
> > +/*
> > + * A hibernation image is restored by another kernel, which filled the sleep
> > + * and wake TCSes with its own votes. Our cache still says they hold ours, so
> > + * rpmh_flush() would never write them again and the next power collapse would
> > + * use what the other kernel left behind. Write them again before that.
> > + */
> > +static int rpmh_rsc_restore_early(struct device *dev)
> > +{
> > +	struct rsc_drv *drv = dev_get_drvdata(dev);
> > +	unsigned long flags;
> > +
> > +	spin_lock_irqsave(&drv->client.cache_lock, flags);
> > +	drv->client.dirty = true;
> > +	spin_unlock_irqrestore(&drv->client.cache_lock, flags);
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct dev_pm_ops rpmh_rsc_pm_ops = {
> > +	.restore_early = pm_sleep_ptr(rpmh_rsc_restore_early),
> > +};
> 
> Its very likely that client would have already send a new/updated vote before the restore_early phase,
> for example, PCIe maps its .restore_noirq same as .resume_noirq,
> 
> qcom_pcie_resume_noirq()   → icc_enable()    → qcom_icc_set()    → qcom_icc_bcm_voter_commit()    → rpmh_invalidate()
> would have updated dirty cache flag. So this callback be needed to be moved to .restore_noirq stage or even before actual voting re-starts
> or the idle low power mode happens.
> 
> For the RSCs using the CPU PM notifier fallback (not using power-domains property), When the saved image resumes
> cpuidle gets enabled in syscore stage.
> 
> syscore_resume() => pm_sleep_enable_secondary_cpus() => cpuidle_resume(),
> 
> If all CPUs enter idle while device restoration is pending, the last CPU can therefore reach rpmh_rsc_cpu_pm_callback()
> and rpmh_flush() while the restored dirty flag is still false.
> 
> so need to re-set this dirty flag in the syscore ops, resume callback.

Right, cpuidle is resumed in pm_sleep_enable_secondary_cpus(), before
dpm_resume_start(PMSG_RESTORE), so the last CPU can flush with a clean
cache before restore_early runs. Will move it to the syscore resume
callback in v2, which runs before the secondary CPUs come back up.
