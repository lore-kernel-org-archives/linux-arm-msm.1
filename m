Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027681;
	b=Tzeyw7MvhF2YW3DcKDrM4F/oUUsGabFtXWqrgRN3+FKATpZd/6eFB3pI+Op/Ho8nasY4
	 o6GT/ntjYcetegvUlFWar8tPtumlgVLrUEJXpQHoWmZRPLkc+Xq0sJb8lTxragoujnAtM
	 FEUNSmoJIzOH+fnRntQSXR679jQvGwP0yGTK4WhpD09X6echNMAn+HaAfroqAIEKe8eop
	 Zp3kbAP7nsdOZZtmuMoSb+Eu0kp8Z9X9ImfAKLmn/MaZcOVwOWwhlLATPjyj2K4AIsnx9
	 tU6iA2JF6W5Kw8sIStk6Dm2IPO85jKIMvzWXnUyWO3+oljefHiN56kjqBCuhLIjdw2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027681;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=;
	b=nL2PVq2H4OrVM/6FtddqACk3dAzJPG8DcZCDoNiRgqNOqt1YVGB59qxEARWJTH3fz/8m
	 qHS5tj3pVQHKY3/ZCs/xrlZ5PvABdTJYWPGEp5qrcpfdDFie28GgMcdan7Uqx+eigNylx
	 /Xltmoy1kCvJNYQJPTGkpvUFYxC993bVsdlKx/FXWH8GImDsMOUt3rJKa1G6zDshrRiSq
	 xt4Zsp99IQSpe1kwwBgNwbhKLZ7UA4VbiHB6elIPyLVsV+itK5KzF85zXiy1RdT1K8uze
	 JJTJuLDJO8W4KMXPZi1QoPDQZc7NOq8Mudq66oj/ayrCzmv8gxr35UEB5sV2MOiKYyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVNrvsKf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Fpp/hbSr";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B78606A32C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B78606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVNrvsKf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Fpp/hbSr
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7aWrJ1461696
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:34:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=; b=JVNrvsKfVwzqnX0a
	WEvmO0Grzdz+grCStR5f2OuMBbDPbMmHxffuFz+YKdo/+CrI7yarZ5niRJLidR7S
	TzCz6aMXqSfcHDcXr9rwl5kOJZggVshq4C1qURUHBws7Cf1MNTCUB/vzFo+UU28r
	OfD7E1aiKxeN+/Xan81Eq+oAmZbkFocPHB3jgMStexyGRW7XnATjyr++paUaqze4
	TG6ijGuSv9kDt4Kk7FaNAPPBgDS3w95cjzh0dRqWJY3Wm+QDcJB7gYH5TVetrtPu
	3ncaVcsgfVdJ+bmrfyVEBE/syRnsXaXyMe5aspiCD0jEWKOwmR/P7AZiXNkSfCHi
	kCZLDA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfr70r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:34:38 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94964828890so93857885a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:34:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796027678; x=1796632478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=;
        b=Fpp/hbSr1a5mxeO7AKeBhieJEjRWpWaqoo5M91BWDhdluKIt6kT5H/jnXwoTZiC1t5
         K9Eic8QC4pNxn2Lzpi9VqqzwdlnnaXOBcrtyh2Z5Ct0rsG/tWRkmGKHmPv5elth53AS+
         rZcxwPpDe9S3Ig7BtkTp4EMNWxa60jPdE8vZHrjfZLNdbN0PpObOpDiqAW8dmsKJB7rC
         AarCGvBPRVPHNhWv6dfUqLetoi4ZbL9W5LBpUTOq+7cWi9ZkAyPhGmB/cy4NGqVmKytO
         Do9XyW8ZxJf1CoGknbA2jEp7/hbIYVVKOTUVcMyBCKySn5HG3mqgAOHPvs129OQufSTb
         peYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027678; x=1796632478;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4V48ah8iMzWqB7agejiV4psQEFvyu0a7kLzIuTe6ryY=;
        b=Ann5QE2tvrfr0gKuZrosaM84kET09zhDmA6mw09o6NBn/Ovp59qPKrDB71+CNwPAu3
         ma8SwHYLXziw7XNq4kNAsp4ybdag4gL92x0MT7Ov7ilQ7NJwPBJmmOVGmBazQUy2y0Lf
         XNErOkrFgRxAOYtKaag88UOGdvoPlbMQHGKtx+kqdChNopJCsTJVTSvOY9HLD5lrAA37
         DuLP/4PeGoaEGy1jHi9fZtwGuY3ks8Cg/IbrMrGicekIyZ1Sj8QO5nwgd5iqx1ObDv6G
         ulxrXq+G1PJ6BGQayNREtbb7Z9e+PVNQQyFdWbLiHHeTJfks3BXxHb50vTJNlwpkh9P4
         zs6g==
X-Forwarded-Encrypted: i=1; AL+hErEJwnRCQqStjIxvQLkSvDE3kZhpPDqftsrnjMFTm0pLHtlWIXgqF8uP64SKptEOtBsTcFHHjbSrjAboYSzj@vger.kernel.org
X-Gm-Message-State: APuU4Z+YjopmSA821gHLVhd2XdRnZLvBM41uvzCItLlzqwevRaYTg0tr
	35K3maWLkfbI/gLDG2xYjs1/A4jz2Urlyk+euQIuJZ/r/d575rtDQwLmD2ooF6nUEjAde1hiTzS
	N6cMkbIWuIJ46LFxnf5kW77EEVowIS8Ah7NH6H51Tje+axYhSh+cT3+g70E5TWF4TAnLG
X-Gm-Gg: AZFdTZeYE7+UrlFgRclpcFfV8EPpA/o1I7PxRasIepeXfT02iUUZn4u7cmw7HSKyKMU
	eh0LcpBf27EKymrH84DrbvHiy8gCC+tkTnloHR4MUMBNXqHatYoq1l+Kq3vzh/wzKlvJ9URqUUJ
	WF1kOm4qNqG2wJz+t4xi0aKars/0mh+Q+HcEOTYO5zZBe2zzegBmcHbo1D0sav9YSRypcODd3oz
	Coy89R+ENZO/yBVsZJuTQgZkgbAhDsfwu81q94V+foovpqLZa9yg8HY+h4lEt9YdWenqbAwdduu
	rT1SqT7faeFsewt4QJjGatxf8N9e8pw8MIsXStQijsPifNVB5U19INddBhFxhFp2hFDUGtzPVhh
	PY7rh/lDDczAS0Nv9U9dwAlcbF5rzu2ra8UBfK2Y0Mupou4C15B3AbKHZ5pd/0UVyIjbANyQ=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5511796485a.0.1796027677778;
        Mon, 30 Nov 2026 00:34:37 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5511793485a.0.1796027677372;
        Mon, 30 Nov 2026 00:34:37 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb07844211sm7817733a12.6.2026.11.30.00.34.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:34:36 -0800 (PST)
Message-ID: <d657a8e6-6929-429b-a112-4c7330dbdae6@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:34:33 +0100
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
Subject: Re: [PATCH v2 2/2] soundwire: qcom: force runtime suspend across
 system sleep
To: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130-qcom-swr-system-sleep-v2-0-4f65a868813d@oss.qualcomm.com>
 <20261130-qcom-swr-system-sleep-v2-2-4f65a868813d@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-qcom-swr-system-sleep-v2-2-4f65a868813d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfX/WUYaD46PzJj
 /8eV53n98P73RItsNkZI1jfH021XNVoCgstLNeQ0Oi5/RwiJimvpA9c7lSAqAgdk2rw24vGJLWT
 Dz7IMbpc26nGu87dR7q4jaaMOlgfsp4=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d351e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=XvTqUEmhFClUwQV5t9YA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: aj0DFTaHAT79B2cXSPXlJNpTm9omhZCC
X-Proofpoint-GUID: aj0DFTaHAT79B2cXSPXlJNpTm9omhZCC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMyBTYWx0ZWRfXwDk7wrnaeZw1
 AhzAQB6hTHCQYuh/4kP+9Zq9zuZ/FrcdWiP0duD6Saruv4alooRniLi0lUygasKkqCaoxhYb8Iv
 SYk4pC8fIno36znWtxnfKHNyWwMo093bwUEdLJ0ZDnx8chOLYl+vOxD2GoEX7UdYHzxiwGt/Vol
 0BG5XtphnpuiSba9xDpRb05XbnlcObgMH2YNY2Il0QBvCjQKcf7ujyIH0N7t/F3JGjdAxrgSPXA
 OZQKYGM+AIBOYLTHDfgv410+KkbJ4/qkEkwmA/MXVVrqsXxQUNHGecZQzrVLoO/3Ozb+8zQ3bWB
 SZMJBr/vAaMeCReQKBNeu6xPQCPtm3oo4jEpapvAUa28zcEMj9PpwRaox0RBzixLvFw7naM4A0d
 HvP0HGn8t6EjRjdYjzSWd5xlH8w3mTBGAx2A+CCqQD0HjsFJRq03sSa5O2DtvntMxm+1DjahBo2
 sl8G4Fq3O97BGcQM16w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300033

On 11/30/26 8:10 AM, Gopi Chandra Sekhar Reddy Kanala wrote:
> The controller only implements runtime PM callbacks and relies on
> runtime suspend to stop the bus clock, gate hclk and arm the wake IRQ.
> That is not enough across system suspend: from the prepare phase until
> the complete phase the PM core holds a runtime PM usage count on every
> device, so a controller that is runtime active at that point stays
> active until the system resumes. This happens when suspend is entered
> within the 3 second autosuspend delay after bus activity, or when a
> peripheral driver resumes its device from its own system suspend
> callback, as the SDCA class function driver does to quiesce its
> interrupts.
> 
> The bus clock then keeps running and hclk stays enabled for the whole
> suspend. On Qualcomm platforms the LPASS clock votes behind it are held
> as well, which keeps CX and DDR from collapsing in s2idle.
> 
> Add system sleep callbacks that force the controller into runtime
> suspend and undo it on resume. Only do this when it is safe to run the
> runtime suspend path with the peripherals still attached:
> 
>  - The bus supports clock stop. Without it, runtime resume resets the
>    bus and only re-initializes the peripherals it saw detach, which
>    peripherals that were never runtime suspended have not done.
> 
>  - No stream is set up on the bus. A set up stream stays prepared and
>    enabled across system sleep, and nothing programs its ports again
>    on resume. Forcing the suspend during playback left the speakers
>    silent after resume on Glymur CRD.
> 
> A controller that is already runtime suspended is left alone, so runtime
> PM is not disabled for it any earlier than before.
> 
> Signed-off-by: Gopi Chandra Sekhar Reddy Kanala <gopi.kanala@oss.qualcomm.com>
> ---

Sashiko has seemingly valid feedback

Konrad
