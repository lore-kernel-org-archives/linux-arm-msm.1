Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638992;
	b=37Ps5mRBJqCKUKkmICbnlHLhKBqAJx+FjgG/fX5w1BJPk4hyeve7jzj2Fe0kHq9cFYa9
	 9h/JcYjkxoVyvCfO64eJejlgYmle17SJxOCDy9jHfY3uBV6EEtH27+6bemEbBss2igBTR
	 t8guR6mvo/kLx6xUu+2yh58l7mINGh2eIIF1a5nFQhStbiKfTHkvkfyvaHtqOxX0yprW8
	 LYkZe50JVOYNWm2QoiX9VktncSZ1Pfl8fqDGbWhle0WQ07Leoyl2HcsU/w07UcKsfjZo2
	 9FoO4rINiS2Go46xkbrkVieFQ6RW5pIh+YfyWaLfZch46/cR/PsP8scoLJmhRc1Mn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638992;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
	b=xwP3FDGGToXIjOMxMvGqTF1HkP81cQBza86Paeh6HYT7DJAQuUZGnXhQhpxn04+EIvKS
	 KEUutGKDKJ1kd5x5lJqLs2AcLFV69H00c9HMys+kFTpS5oHYuKfwtZ09eyPUmFoC5YBeG
	 O//2pyeg3i6+prk6C5IwHdcnPU5UVM7qzuMsvMYvNHouyzBtM5Bz3aI/UjHbBvk7VGwUw
	 WcEXeauWd9ien7vQ9L3s4UmlE9J7V4LFR7nvCjkKQOOMuzKITWT+kqsezYGZ2kPlPcOr7
	 Ndvv2BDcFcuub0PlVzIR1Hz0JB1HNgGeCX3df8mnUqjOrGqrNokVOjrbCecgHjp6qqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="jasPqO/9";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPCzv4Qc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F761606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:23:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F761606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jasPqO/9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YPCzv4Qc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7A4eiU4112734
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:23:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=; b=jasPqO/92snkiJ1L
	4IsIWjWheTX337hTCbV1lPcMh5Co+TFpRC5WgCEFoCgHUUfstQKlkgn+t0iptXTU
	BRAffcDzZt2pGcCPLMq+7r2QaAk1rGxgjYZRFOq1SkeDfvkWCihNg/heJS/l3JdA
	N6AJNBLorEpMkVyuGipWvIyhllCnVdz+QXVeJ11q1QMIk6f+P0tjYPWmNQN51ZoA
	8ptL0KG9z+YkiPvJet8CoheH+vVTty1dF+SAXJxjT47oQlnsrpnHE5Vz1ClWxTXh
	GctTBbTs75rNW8wJnUmVx6vQbz9O+ESZTQjP75HN5Pa+8vc7V0VO99YR0wJQ8ky0
	uGoS7Q==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt025j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:23:10 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921df409d6cso6257936d6.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638990; x=1797243790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
        b=YPCzv4QcCzPx5ZbPDOM60DJLg50wtRK7Wu9/8SJ62oMBtZWFl5JWgwI2bCXEM7g3pe
         rC6K7wzbf/j+/uR/Yx6+KBjBdBDdJQbm8HPKmNsFCfSinOHJ1GJ7+iq4EC8NZslT7wAI
         xWWqwrjFxULwInQKa0HclVUSaum+s9j/NUnzYRHVOVtidPXjg47WkQ+hZ9mRVbpCxU+/
         cbC1g8PdD4+B6h5abIMhls6DYKD/kj7mLWmAgbHAhLVlUE+3UaG+DS/oqwydQfbbAqsM
         +VHyX/715qABUJ1NXC8BT8Vm4Iz+4kZ28JcRIhgFIUJqHXkHXUUGgJDNEADHVHQi1+Mg
         5ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638990; x=1797243790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75UyCF/bPpXiin0Yi+jlug4M2Kc2EtwLW5VZMS7Dy9g=;
        b=dQnMq3xNZyoFGH5v6q/2tDjQa6/1ml7BJb2lqv6FAUB9VbvO0ooVVqsXj54tpSY/CK
         3+n2s2HiCQ8aely1Icd4pCeJZt+KRtVba7EKbzefWemcUWrynmq492+LbNqlyyJvb/H0
         hkc/Ake/8mLLiql0ooSE5PD8SU82gmv0KRXu+/mFQw8bqfCzB5Iv6MSapEczm8TtiG9V
         pAfflLcATs3ICuzWcC2rybLydAzqkdCRroTDQPGdBlh8ge/GC/OzpkrOdIhxMtUYvDbq
         ccTkZsgSmhjayqaPOeIl6J9An/xDLZmwv9y7CuISyLIQ+ZWUYvJw1CI2OMFM8jaJY0rb
         PBUQ==
X-Gm-Message-State: APuU4Z8oQEtUxCMySVmXFgtWOIFGOfB/xtDYWS17acCSjE2v7CFQhsSR
	ABhl6JRbum5wX/mg/5Lzn29qOIuofNOVfy62phiZiaCYVryBzBxz73m8K9z6keh9gzexM7xITAM
	IZtA85LkhPNSvbGnvLDuOf55DUsZEQbsN7caUjtmCR56U1nKDHXYFuKNh1h3x8DXIAj8C
X-Gm-Gg: AZFdTZevLeIOMqNz3usXbKmWhTZZiufjc0978OAGApNDqHrZKWeQmcEyeOjKfoZVnwJ
	6fbpsDbDc9+43p+1p8e1pGvKy+7CA6nSBOUl1o8nIHIJBuWVbAl0TlOLg59DTlQqzqTjECjlmmA
	ENpl/iCSHl4FFMn0ODQLGmZGgA7u0rhtN5cJdAh0FPCMAet8hkH+WSDL/S6+IfEN13Dg6UW+nq2
	6bTOJfVgLEFfcaHF0rzgaYmP3AbaydRZ9mZcT2U2TDelSOGUcaDsv5Kbcq0irPSa8bHqpEd6kwl
	Wtp+cbq6hRAVupxGy+IUIxnO13wAIZmpBBR7oBoVi5sld0CN2a6hNH9haFZb4UhHoFJ/xh9zxDt
	E7l25Dgroqp93Eal4ZoaJc1Y3v1Iqmevla5HDWDRgyNE6b9B1ztxWAURaOTOucpaPiDe8Pg==
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109442161cf.2.1796638989958;
        Mon, 07 Dec 2026 02:23:09 -0800 (PST)
X-Received: by 2002:a05:622b:25c:b0:55d:3b63:28b6 with SMTP id d75a77b69052e-55e46005685mr109441841cf.2.1796638989358;
        Mon, 07 Dec 2026 02:23:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5536c7e210sm205509466b.73.2026.12.07.02.23.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:23:08 -0800 (PST)
Message-ID: <a1d80aa2-aba0-494b-b506-5adda8b9a254@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:23:06 +0100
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
Subject: Re: [PATCH] drm/msm/dp: write the Qualcomm source OUI before eDP link
 bring-up
To: jens.glathe@oldschoolsolutions.biz,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-dp_send_qcom_oui-v1-1-b0b2332dd226@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX1v03+EMwiVR2
 iJoXdaXIQVMvvX7G6pln+D5d9pPzhw9paisnQ8s7KLuvEquIAXUi6g7UENrkozZjnGU8NpW2o7T
 ag2BsTtr+xauflqRVkEUyKkMGx+cjMc=
X-Proofpoint-GUID: Kd2JfnTgVKLFzwKlxq0G4Y63Q2CnfYPK
X-Proofpoint-ORIG-GUID: Kd2JfnTgVKLFzwKlxq0G4Y63Q2CnfYPK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyOSBTYWx0ZWRfX+5BfxgMBJclU
 w/BC32qeZzY1DPz7R8jsp6onNezE+j21hQZOTw7AV8kjy94CMcgfeku5Z3SdNzzbjidnAeRS+uF
 zqAQKl/7VE73BcxaijBqdUcgzV97DvYM5hywSrdrIhtKBQJmK9npH3Xtl06Rofnnl1M62ABGeN9
 w61Cg3fyxxO+3XYTw0j5WpN3bjur6cYLP63BkBcRncmjBOMHw5J4Jwd5+fyp+D0WUbDuLQZxc4b
 fXe9D6yR6cOzqo5nYHLWkQDmbjhHGCWd+gHnLdi0a8oZRcJd+UZIVzZSZhJvURU2utSAOZtUgFC
 1ylIZ50y/SWxqL2mlAU6j/MKKnqWSdI3Sjah8B1532jLK2xdxYqTPAjqnuT1EV7a2xOE6I22he9
 IHlnU+nJpYcDFt20movOsbkeuNMaeZp54XLjRECMOogvw3CmNSOLuIzaUy9gPgSgWSwM3hd504J
 3GN4nH/sGSrpO1cnMaw==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b16890e cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=gxl3bz0cAAAA:8 a=kH18mjVpHRyMZDmqRbUA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070029

On 12/5/26 10:55 AM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> Some eDP panels, e.g. the Samsung ATNA40CT01 OLED on the Lenovo IdeaPad
> Slim 5x, only accept DPCD backlight writes once the source has identified
> itself through DP_SOURCE_OUI. The UEFI GOP writes the Qualcomm OUI
> (8c:fd:f0) on a cold boot, but the panel forgets it when its supply rail
> is switched off, e.g. across s2idle. The panel then ignores the backlight
> brightness writes and stays stuck at maximum brightness after resume.
> 
> Write the OUI for eDP sinks from msm_dp_display_prepare_link(), right
> after the PHY is up and AUX is usable and before link training, which is
> also where the panel has already been prepared by the panel bridge's
> pre_enable and the backlight is not enabled yet. Like i915 does for the
> Intel OUI, read DP_SOURCE_OUI first and only write it if the read failed
> or the value differs, to avoid clearing any sink state by accident.
> 
> Use drm_dp_dpcd_write_data() to check the transfer size as well as the
> return code.
> 
> Root cause found by Stewings, who diffed the panel's DPCD between a cold
> boot and a resume from s2idle [1].
> 
> [1]: https://github.com/jglathe/linux_ms_dev_kit/issues/102
> 
> Assisted-by: Grok Bot

This tag has been deprecated for a while, checkpatch points that out

[...]

> +/**
> + * msm_dp_display_write_source_oui() - tell an eDP sink who the source is
> + * @dp: main display data structure
> + *
> + * Some eDP panels only honour their vendor specific DPCD backlight controls
> + * once the source has identified itself via DP_SOURCE_OUI, and forget the OUI
> + * whenever the panel is power cycled. Write it before the link is brought up,
> + * like i915 does, but leave it alone if the sink already has the value we
> + * want, so that no sink state is cleared by accident.
> + */

I don't think any of these is useful as a comment in practice.. this
function just becomes part of the init sequence and the commit
message carries the backstory

Konrad
