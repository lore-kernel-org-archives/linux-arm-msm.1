Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827808;
	b=0Ia4Yz810dPgHWKWObb743es71YYhmikD/BqbPI2wcn1xAeVLUsX7KmcTxA8ja8UY0EZ
	 dEA4AhNzvfdjBe0GKiXAYBH4H9LyxKvlsc96f8msOvQxQ7JcaojzyavCVPQfqYBB20E1h
	 a+oEq5pXuAeq4cb9r69ICmDrTLPFxZs2txJsp7dIKNX/ElFiLiliWYCNDnohsqRvBXnYD
	 MWTdpSe1EfcMc56n363VMkubz+Lozavynxa/BXPJZ5KoGc6j9A/8OpkT+HsiEht4W+yz3
	 zntmoTLnayq4+4GMqyqrBlZjN1ZAI04h+drgnUndw6gAOYiCDvTR2AWRLBkhsKqyfGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827808;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
	b=EMkkhu5myRT0DMrBLHUQrmkNFN00akO9J3sTdxArdk1YjVLU8F42PkNXTC99Zv7/cDJi
	 jVGjFRfqwABrmAzlrFVLCrftnaNP0hXmkqTEZU2g8CUPk/hpoEMAFBdnOYBhsWPqYkmHP
	 rDGiUOnBIzjvumR/aQISKSgESxwBZBpmsZUpKWnjVC7aO6fbrSfZJCNnljPB16uxmpeDz
	 6Gm3Yvlk7FXSRY94S/Fih0iMTtIPYYVcOoUANizUyzyA1lrUHViY1ZBSVxdnJt1vWyMzg
	 LpTB9Ua5rtWyuvgrBNlk+venpurnhRTshDXnKmnJQRR2hJLFQw1edhwHOEthucXMVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQnSPA++;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073C5606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 14:50:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FWKX1P1L;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQnSPA++
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EISx81918883
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 14:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=; b=FWKX1P1LJ+pLA8il
	p/ZQQWNkxonHTVWOGd3vdOWIDKaudFMWcsiu8utFOvdFeLndTb/qgLvp2asuiKfi
	Rn4p8s3djjh7Tm4nk2KwVp1N9vabwJFFO3wVJ2sI4RskV9bwwM57eRJ9flA9GYY6
	0/Y2IpaCcDaQkiBWzyE0hgJ2rJohEsxx4jUUXGJtTba2gBoDr54f6mhXs4bLpfaY
	c/mn/zLleVDRo4QeAFMmi5OrMKrru1Yzva98DKrnvCSKtWsSrpUU0NS0p/F4XTiK
	j4c5OAgdW27BbyCP+4O/YXMT2WXYXrJhbj5EtT2ivrVxkW1Kea6t3c1sLw+ITU54
	kK+rVw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mug4x2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:50:03 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a82728c30so23407285a.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 06:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796827802; x=1797432602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=kQnSPA++m0ssWeiaFm6E5esN4+hhiTUP0fUEsMsNqmehHCp4+4QHvDTUI/aGrC/7s9
         EqWQPh2MpvZbW9j5wrsmI4VFL1F/25BQ3GBaUJbB3a/UXF2pVcrSCT0Zl8xJNZp3Bf3c
         A+NZSL6iZ2t6GKi9hDY+aYs1OFPydMkzQQGB7KPonP7iftJ93pD5q+OC6IdjRFnLmSSt
         DWnQsJWN96DQkZCaZ4zUtHXjED1/1FEgNZnYaan0JMMfNGY9Jv1a0qQ0gzEeCkkhqj6a
         MZa9oRivHY39JkjFC8e/fAF7W51Zw2G+5LsiFFsW0auf7PqtYXutfviXglqJ2gQrBSiU
         1U9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827802; x=1797432602;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pay+wNTVvOdPfoFALWVYOE2vpjDa9kHKS9QqwnCyM1o=;
        b=JRe/D5qAvKLhSsEkrYql/NessiH9Z/B9wYfoDl88WRVqYqUpIk2vRwjJdM9gt6Lt0F
         L8/wTKwiGbrSvoPfeH1NHpVuXX8wvzd5MQL6McdKpab/hIV9XM7R5KRh0TO+NY5KU2/7
         s9FDNqryXwxHLRZ+sk5ZY52mkoUCwUeqlcE6sX8V4dds0VB3csKJn7c8IcM8xwWikM/C
         OR457qFiMxpAXNAEdPeZIb/dy+s4mVCmivG4yI9vVRp+acDSBeG0mcninfgZAAf5Cueu
         PZTCwv+ZULpoy4R1CLqMd2HrmX4LJ769WFzE4v5aItpYtUMVgrsWHrL5sdRru9Q9MtTB
         2DqQ==
X-Forwarded-Encrypted: i=1; AL+hErH07I5dqP6QO5uvJJE7kCgqbCycq+N9USvk5fbOJuok9XV64lK5uQEgnd2vK9o9tCM143mhLGJz9PSvOeN2@vger.kernel.org
X-Gm-Message-State: APuU4Z++pXPkrVo9pySUAu9Gt5hpbPZmjB0WIVtoSx3CnUT9SiyeHPEg
	UgFSbjszW8BXj+EHN2vkfH8Zh3yFMmbNyNZ3jltuJZRVJLhnbj+CSmOIp4RU2C82hIHY6vejdEd
	sZgklU6aEHmUBf4iEgN/VsJUrCLAxvQCO/MP+Nb3FvGddrl5kf/BWtoOjdAkI7ziueLCh
X-Gm-Gg: AZFdTZfnl9eFnTe2mHjnNsoOOkrVjGeY+FJ8kgjAaMfEVFNX7bZN1PZmg0W9eLDzzQR
	DAefAcW7zp63j06xflYgyUH+8aLRWtSngtdmcH4pM1Gv5x4EhsLVtJtKEvmpbAM5lnzYLxrVtuF
	kgNeKXReeIok08aRBy2LTekSLK6msEfRvv9K1oMRQETSBAOHSPQ+39odMRn61t3b/kqgoGwYRni
	k30TZmHwRG/tc5XBHsE6VStsI0gvwSqCnZdSsRhTmc+6VkL6Czs/7bsMfBWM1o4crdDhnBu1za2
	0K5/ysw4I6M6MyXb2ApurAF/SwFC2W3USgSQAcmj2M9/xE/tzsv1BTnvNzb5kfdLX2kjmBpOtjt
	Im0Ffc04UGjHcrKlNcOsIWSzNgQT4EkoQXy7uo+LJYUfhcoeUhdeRjth9/NrKnaH75J/2/w==
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225383885a.3.1796827801545;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
X-Received: by 2002:a05:620a:a8dc:10b0:94a:26da:35aa with SMTP id af79cd13be357-94ac93f7322mr225378585a.3.1796827801017;
        Wed, 09 Dec 2026 06:50:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66640960sm763303a12.16.2026.12.09.06.49.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:49:59 -0800 (PST)
Message-ID: <8b5b86ee-eb13-40fe-8520-e2451945ef13@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:49:57 +0100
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
Subject: Re: [PATCH RESEND v6 3/3] arm64: dts: qcom: oneplus-kebab: new device
To: Frieder Hannenheim <git@fhannenheim.net>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Robert Oscilowski <drgitx@gmail.com>,
        Casey Connonly <casey.connolly@linaro.org>,
        =?UTF-8?Q?Jean-Fran=C3=A7ois_Bobier?= <jf.bobier@gmail.com>,
        phone-devel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-kebab_dts-v6-0-94aecc0b5bc5@fhannenheim.net>
 <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-kebab_dts-v6-3-94aecc0b5bc5@fhannenheim.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b196a9b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OQN141zOAAAA:20 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8 a=WE8o4AYwAAAA:8
 a=EUspDBNiAAAA:8 a=0q0syt3hQrrWoPH5w1IA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22 a=6aV5INxNnvWGCTbEtcBN:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-GUID: HOr1NzxXB1FsY_UIBYSYLROn-T2esrjd
X-Proofpoint-ORIG-GUID: HOr1NzxXB1FsY_UIBYSYLROn-T2esrjd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX/fjLVVfxU+SS
 fR30V+DZUv8e06/cL5YbdP6GLKgG//Igo/KbguJcW8jU+IaiCasT8EGz2/EkuXw6mdWS69jQxRq
 HB1Cre7t6jRrhDvKFMC6EKH5C95j/2Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NSBTYWx0ZWRfX96Ncz844Fx3Q
 wY+AIf5hRBsKgH/PAcwIsB3vivEFlir2kxiymGMvyXhRNC0gZXf1H18XIuxhYZhYRWBEDNq3bYP
 +Pcx36R6XogwuOu83fwYjlx4Y/oho32MLPtowELY/VJLbSTM6YvrZcweCkrO4Bk4Q6wprbkkFNf
 u7hEhNHhfG1MGUcwD9G7QPLW+9giBg1gzbNplvfevdt3tSsjCGfdtDiRXV6zoO03WYv9bYaivFf
 aZNEATRbVAErFoEtHFgNLPpFrXbMMlUXXihrTHIbxpuFw5bm/cLoHV7r3SbpkDQ6gs6MqJ4Iujr
 YUB4WOfEU2hQcYV0em7rYeDvdlH7Rhx1d2gKJyhajO3DgADtzj87yzT+B94so27KPN2UMJfsgsZ
 tmndn1suvP0D0hdf/Bw/D00I2JZCvZQcu45yrUpAie+56pSYNZg8cNZp77h6WMKhs2r6URrInR2
 JK6LXCJjBTigaMqVzxQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 phishscore=0 malwarescore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090055

On 12/7/26 1:02 PM, Frieder Hannenheim wrote:
> Add initial device-tree for the OnePlus 8T. Downstream reference is [1].
> 
> [1] https://github.com/LineageOS/android_kernel_oneplus_sm8250/blob/lineage-23.2/arch/arm64/boot/dts/vendor/oplus/kona-kebab-overlay.dts
> 
> Co-developed-by: Robert Oscilowski <drgitx@gmail.com>
> Signed-off-by: Robert Oscilowski <drgitx@gmail.com>
> Co-developed-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Casey Connonly <casey.connolly@linaro.org>
> Signed-off-by: Frieder Hannenheim <git@fhannenheim.net>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
