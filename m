Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797833035;
	b=SmyVGWqd0Do96AyiKlL3KVqeEkAH6LHYzz+w3+9m/35N16dtzzjckQl9LMC1B76OtXc/
	 IaGZUWduaeJGxFIOpIND+OMNuc46YF4GdPGHWtL9VMpajq2UiC9KuSBxCcB6j57n99HJK
	 x0M3ioJcfD+Ml3Jjbe50kKjF20UHe5py9MfoJlGm/y+g7bGvPv7YbXH7hOzj08F6/Dt8m
	 AyEcUJsCfR3t+5nuzmillw8wTufzUHxUPHcdlENi+cLH6JvkDtk99lV0+nkDjJvZFpQCE
	 /X73GaQuw4pR+I2h7s6zJTaokEZlyag2CiwvQ+Y1UM2aeXjNDTTAaW16s5Qkb7rcTyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797833035;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
	b=wE3PRlJKCWArTbmfMMd2JB+Uh/X58qTUz1vGUj64WLHbCCFWLBAZvdo0CBu9A6km6vQ4
	 Uy2h/7N/9Cw9w1jaz+OTRpkKZzDI3OIOBI3fzrNctS8wnjxdtcGH0x7Toflv4ceQaLNxB
	 9ZiebrFoe5xDWz3iPziEDWJTT5V0dFZRalRlVztyJtyL97JEKQG6aUGrgww6V4iQ7Up7k
	 xL3//HzVoIdhdZtinThG9adlhpqaOB4XtVSPxoHVYVptR4FB0/VN0ySZgdiDEMK3LvzcI
	 GwAb8l4v2MCW5y+HdgW/W2OuVrHkH+VTYKPLvWcmkDoMstjaGP3wX0bZVU+80QeYS8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="S60V/ey7";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C8A606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dnQ087wm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=S60V/ey7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4agR83351347
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=; b=dnQ087wmpKpBi4oX
	bEmvnb2PbaWYJ8sxps7qKGRW294naqbrUOa6+niJXN6HvbPINoJFoYwov9PB/Yrx
	X1z18mJSbgIA1CbGp0TVJuG99VZCXsdAC7t7Gg8GcW1JLwyEooing6H3Pku6Vxo5
	eQjgfTX1wDLPNIJB9lYJTMxh164spW8kYdFeCH+aNiuWerUP8VTmZmmBy6SlZkeX
	sXIFmyuXl+m9up/DEGCatdLQGMcqvWD7scwAbK7lfZO1Uci5LLewrXPg7qpDmZbo
	jMkcUzZYVKvXIcg/Yd/OTBeGzemE9UFOHZHGd539tVgtUO68itzwWExyLH9BptlO
	NREEow==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj0umvc4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:03:53 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2304e2653so2798499b3a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797833032; x=1798437832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=S60V/ey7NoaPe7lrFzIQe5rgN6E+izzg+Q9JRgR+DGoLYzrpsn72FscGmzMj617fGI
         mDVysY/hRN8C+8s6V3jLFVmcQdeI3VSsYQd2tp/aqk/y/q19asC4iHAM34sYEvRmD5pp
         MKjOdF9rnt2uCLsmwPW3gQDZ2Z7u2QIfyTO8eZxlOqGrOalDfq938Nrxh8LuEA9gMde7
         NrdHaBNBHwsTwJ8uQZluNOpfsKdypWqN0Xr0Mkov1fvM3Uq34GbtdLpaxXptUI9FCBho
         GlFvcohOIa0wHsgy5F4jIByHfmU2dNhCCEOFX5a0uzTADUkxuU3KoNi2G3r9kJOxso3a
         vYpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797833033; x=1798437833;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xwtHkhfi10f+lchYon2g6OJqinBgprmdKa/W+WENjYU=;
        b=AQjRkmPnFeX6zMfif+sFjHvNMnDZISvhqVFMvo3EukxmKJrHbc8OPcTZkyQf15oTwp
         zZKvEtvCeDAOZmrvfvEJewNRMp1ZOmyksDs4EhZWBf6HJtYyaS4r+ZMddkr2szskdoyY
         rAFP8jEmjo8ZbUarQLOuiwWNnxK8HxBELVD8pkl4PbGcrcECe34/DZZfNbSfUuMeOimm
         jVXWI/JLUXAVDuOddF1JGvgMzCRjajPQ8JjGX9iS8VeubAk4ZslytOz+rGzAMtSPBW0e
         HlYtKq84IpUNwoTpptv94qM4OY9WNIG+1rfjB30HAu8VemDYY7VnUh/8xhUU5jBukuWq
         2yuQ==
X-Forwarded-Encrypted: i=1; AL+hErH1yN6gUwuu8vcbX0E8uOAkthvhXl3rmZxxydgM4Ru5Al9hbN9LUCNW0Qc8uDGqkDHX0UMFdRSW+LGQ7+ui@vger.kernel.org
X-Gm-Message-State: AB4q+uGLmhA2lBAixJsG7+WBCJAES1rdozD1oo6tLaqeQJ13EKq8FjWA
	k1ioDpyeQNUTnjQ3XXK0yylL8UyoxwWNdv0wzAl3aJ+H31eDjFYKAOnJHIBjT5hYTOdaQBMqH1f
	QG78J4au0BbTTJr09vuGwtH23HPkpDGmLkYmapVnnu6dwXwjSl0Pzir8rP9DLZlpoidgy
X-Gm-Gg: AZFdTZc4e/lvafEOvZ5JSQk0DR2GmA5tcEGCM6+jfPtSt4UVcGNhDwSszlxGTTQ7IDC
	RsLgK6HePjy9GYoL+NT7JmstZiqO/Wi7o3P7LBMISsOncD4XYpe6ntfv3mDNyP19eF4ydfHeNQn
	6ccL3CBlyG2rmyVRsfwmYnDuTKuRYXC7ceQu3eCq7uyT2CTLhWQkouSSud/AAlKcaVzZbwCXfy2
	fC7ac9aKSvY3p74NKWP/uQlUWXunJngQ/VqLo3+4blkaQDGsTACHrEZjT21MyYjjT7ZnVmeDeqc
	0rAxehCLBcr96gCP4wN23i0egHWx4yVWbn2OLS77dWdvFoEKWN2hMTkn3ceqmj8mrZg3zRLDySl
	k3eYde78N4pa6syNThiM69sQJPwLGrQiPFTWZHP756X1bhft9vMB2qEyIQ77zEFm5/GL4b1ztD5
	dFfkpL95MJ1qQ=
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233678b3a.59.1797833032508;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
X-Received: by 2002:a05:6a00:9090:b0:8b4:b88a:c2d4 with SMTP id d2e1a72fcca58-8f246df9002mr4233647b3a.59.1797833032089;
        Sun, 20 Dec 2026 22:03:52 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fba4sm4479132b3a.55.2026.12.20.22.03.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 22:03:51 -0800 (PST)
Message-ID: <45f09d1c-b9c3-461b-8f6e-695857e256d4@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 11:33:43 +0530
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
 <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX5kzn9JXQbmaj
 vZcdx2uwePz2M8QeUnZvmx3vnQ1+kmBiypuHngmXYacvayBQOkfq9vsa1GxGRWHVBSOMz4DXxXd
 tkdhQg9FZBnHOobm8/KnLwDkrMK5bm0KZiOYa10v9NncAbAHwlND03HXiUz/0Ttddg3r1puX9HK
 /XvhAeW2OopfCXOYOdQCRq5cMqsLi0R87cAyLPBDlqxmSFnKiY3lZ1CsRx3LqeO+8BG828NkWAy
 lEM+z53fsej9A/8oHgxTEjrZaETg2WGCgukcwkiq+WW6twwF+MyJd9CryQTpgZZzTc7I4btpkkU
 sWr9qCvuqer5S/ziWZ9yTDVoWtlLO9aBvokUtjaVvjzDdjOR803jmoUHnvBWuLVwhfi0rS5q9JI
 qQHu3KGrdaLOMRV1FxK0AOjorC865WQtqYLjLgyuTgMH50Ds4s0KsXCEQYq7fqwu+h6YT8U7yy8
 P7WhW4oM8ED8q/H0xJg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxNiBTYWx0ZWRfX/8be53nz1XJ0
 yeva9D3JUpa4e1vBLX0h/Q8ppO0caSyARJZZLb4iO4d8VFHIjjHWKlhTtmVfuvyzg4R54+um0Nz
 wiS4TFONI9gOhL/1LU/o33jouqs8RBI=
X-Proofpoint-ORIG-GUID: izTlq7prJUzAGVXmajpLMjuL0XsGCW6t
X-Authority-Analysis: v=2.4 cv=P86vFSAu c=1 sm=1 tr=0 ts=6b28c149 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=tBlJTpjxwcjxoTm78QsA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: izTlq7prJUzAGVXmajpLMjuL0XsGCW6t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 spamscore=0
 malwarescore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210016



On 12/2/2026 5:48 PM, Konrad Dybcio wrote:
> On 12/2/26 1:15 PM, Konrad Dybcio wrote:
>> On 11/23/26 8:51 PM, Taniya Das wrote:
>>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>>
>>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>>> ---
>>
>> [...]
>>
>>> --- a/drivers/clk/qcom/gcc-shikra.c
>>> +++ b/drivers/clk/qcom/gcc-shikra.c
>>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>>  	},
>>>  };
>>>  
>>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>>> +	.reg = 0x20028,
>>> +	.shift = 0,
>>> +	.width = 4,
>>
>> My robot found out that on shikra, the register reference claims the
>> field is only 2 bits wide
> 
> And on talos
Yes, my bad, will fix it on both Talos and Shikra.

-- 
Thanks,
Taniya Das

