Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229269;
	b=VaPzrv6ZzKzA6BoIey6fDtwzwQbRin6o+ng0LOSgRUjZ6WPzGJ8BPFuiYUOiEsFmFlJp
	 is3j+BS/hdWoA9oIVc09cRNOaLTtYWb9yKEfPHAvph5McfLZvg88PV2J5E+w+GPH+2Hmr
	 oI66wkSAS29088gPBan5NfCOTGs8uFNLMFbAhdf7NSfhR1EUBi3YIZSixEoqomCL9fH4f
	 UO9NwD1gjHNg1j3ZvK8JLGUPsbHvDTdTvcrTchJYAMaZGRQgw2kw9G9+pisbstCjR4wVa
	 mtY/ZuIhuHFqJHJZn7+9oJ42mxa8FEJ6sPvUKXplG/1q7lu8ttQn8kSOzFrmrjrEnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
	b=0o0yCE+Pc5plA3Edyo4zEiT1IpTdsMr38TOeQXE+QQDcjAdFuAD9nNRaPCJNSzmW8pRJ
	 yM/SfJmSN7vuTA39/dSqPyMogZldUvgNWZUohsFCBeVsSx2t7B6xp82TwqPWpA6XGflJB
	 QrTpuW5AmkAxCbuEn0/UxhoBW/d3gFP74GFZxgo1F/rxf8qmdcABHthqiysKIadbAjygT
	 FHyaTqk+qL7FLzINwLCsysCh9qc9h0ruzafPTLp5d/rXBsypnOsAjUQEW4kW0Mt4N1KJ3
	 o3aMLiwbDJ7Wai1foHg0HdN2V+j2BJFFcTgBaJFyEME7smhSk3OVlELzxRP7Qmv35zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E516606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 20:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E516606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=glDLZOWh
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPK1XAA1032065
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 20:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=; b=KBq1p88qy5Ai2kfw
	2XTN6/OmwmyD+BIeC2NL8r5QvpLAlFwp1/a2GSM9HuQf68xzwYLPL+zfLah5Vd/R
	uDb2dPffGkp+M4YOpm8S4naSeSDThK1M/b0V15XpLBWejQeGix6xwnfbK+dAfaVJ
	Vn3aKcwHZjFRekNLjhOd+QYyFyT/rImUuph6MbYYwG4Z4dqjwaCvdCXT1T8VWZi5
	1FhOmQYtXTTXvb9X60fk7Z5cCjMzdgDEVgebaVcbhg6Mt2Q6ZZszAw89XWu44gY9
	H73wXa0gTblZPszaDEM+/4s++jBJdpuf8PDVA6sLCFcD7z3PT3ubJPgaLrvEY+qd
	V0FXyg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wbvq7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 20:07:48 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso2502835a12.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 12:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798229267; x=1798834067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=glDLZOWhTtKfbc/m0OZ0Z/+RFafDNYcHhPvCvHImGN9cfBN4lD4rsKiEINhkccMNLj
         F+nfOuz84eibsjExOunrViDCGCK6tCmU4y3Nt0z/gpYbA2KiplXoi7xApCyKfvrZ4uUt
         61ohEVuLiQzfhkGpwMkrb7CvWX/JFDVOyyoJcWpewcbVAR9kDKCn9Ew/ANsr8GnymRcg
         gLmJAYpM2lGU9g8G9989767D/pHr1L6aZauW5jRHWw8EVqlgluybcEmCe0RQyVkhyzOh
         bP3PMmUa+LqTCCNYk8795FQ4+PEZwIC1rqApRt4iBGApYiIOD613VMGRjCwJaASi/yp1
         Z9WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229267; x=1798834067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=GJxCwBB1HgSYhE6NR6SJ4whCFasiUDzfW0DuEnT7/uZhCyKwNCbGlhZ+E/jFaKtRid
         ucJ+vR75E1eDDWm3iz5doneCRX2Ha/KoEpxZQC0+zXNN0e8bloEbx2u1Ih/7s5Jv8SKt
         XYov8012bI9vQvL0rU94PsxLaGALdB8Hq1YQ9p6lpIg7xMs92Fo3A7XCQXOh7kbcuqf0
         fonKvbe/tjvJqLwjZvROiVek1y2k5VO4QjTRF+dB/k9D1ia2FxBh8jSM/haeH6YGM0Ak
         4MPUpeCqv4gQ6qdBseN50IPRtdPojYxdok4MjgBI91/dnoEYJfJJnuVoOdGj07GpvHwR
         lOpA==
X-Forwarded-Encrypted: i=1; AL+hErGZJLojR8B0UT1GXDm35dmSz9bOSGTCPe4yL+GryuDRQyRuyTb2aJ0+vAMzPmOlszwmmBkrv/tF0odX+9z/@vger.kernel.org
X-Gm-Message-State: AB4q+uEzmF+2BgRp8oUDYay1UuXRq1FjaCARoVmyJt5l7hrefTcCj3uc
	y9wH6NPqZ4ka2WptfN8igwzZOcHoU036kcqjjrv7kgMefhJZVv21TqDsezCQM0MVxYlYxITCrMl
	y5ph9PEyUemi3A+mIk3E1VOk6ja9uCwaDktLcm+1/b6i60gDxpRb4pXLYkH/tYiVt18r6
X-Gm-Gg: AZFdTZf7E2+spV5/8EmnmEC+Iuouiv/s4SZEQSzMOlozvB3b9jRgNyeNa+8H4MvOQ7Y
	j5LroG8spVvepIFDG+O6253pKKMGNgYJfEpRxDiDGL1L5tfvVGja1XBH48oODOZRG7zgBaguXJS
	a0T1TLDKQeQtE6YVREoacgysRGkXZbaTAZzVoh2qEvmHPOcIRRGdjgBPJX2IhtxFYdFTIkXBNc7
	L0GUd7gNjgA+DWCTErnByEQ2B6lY71CvEe2mzfu3Q8rpoIIaoinmzYmUFCEebJjtjL590b6lNCT
	5jcUeaOB04gPbUbQbZpU0eJZhWvS8ipLh2yEZmWEDTBSR1wLCVfS27DeBu0jyXv7Ej1Gb2lPrg2
	rmgPvmmR0s3wYxW9JDvbkCeJemCTFl/ztUqXpAtb17KV6oclgkoXNpmPpgRHbUknuKiXNAPALwB
	53ZrpxTlkRtSU/GkFoyQPQ4GPsTjrwqk6/e85yQJQ0YRUEf9lqmeE=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460875a91.10.1798229266997;
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460866a91.10.1798229266549;
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Received: from ?IPV6:2401:4900:88f6:17a8:9108:4bbd:966:445a? ([2401:4900:88f6:17a8:9108:4bbd:966:445a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17206508a91.1.2026.12.25.12.07.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Message-ID: <69ada3d3-ef3d-4633-a417-30bbd7314a73@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 01:37:38 +0530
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
 <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: P4c3LT8xoIE-cRFJ64i3lH9577jRYArK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX9fTalSivxjfE
 QxgNuHBe91wUPhK2PoTiREOc7OA8LicSAaEkFAOIiAmZXxJiyyIONPM5h8spfFIqZW1NKdkbScw
 3m/umIW0xUBj+/K6nJRV/8whM7fr/Rs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX2vH3/pmX9Rdv
 UrS/PszSBfDxZ5ne0Rvf7cIfAsj1VgVDEEYzX970mBSlxkLnGCPS6AaULiPVGZRBfog36lu0oBg
 akdxc3l7+DNgjSWaADL5FZmRJqy6mvR8E6awAgHcYTYGrGt4kKu+wdtwocMjZR6ortdje+DEmz3
 STakWjryaCd5fkgzHW/EvsULRNvD21dIIben0wZ3sZea929b6m26gEbPQNugZfhLA4m65MLCxDq
 0IhS8xqovcbQlpxzMhLyJf1BNn65/cDnBf4D8WfDDMWqyrhDtuES5KTWcbAmhbd3mEYi1g9q4Pe
 4Ijwj4anRdD1Q6bbTBtDmItZjQeuEL+77HZaISLbeNcLZxEF5QOww8FEO2TaNLlzq445utnH5pp
 Zeo6hcZ0lsQgnE/baeNxKhwW6VqUv9NVmlTrGLFK/M1nilo1eGQoxXUtZsydhS8YyzyG71n6GzN
 SZGchp4b+2P/mMMuI8A==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2ecd14 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=CuXeBNVtSJWaSE-dq1kA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: P4c3LT8xoIE-cRFJ64i3lH9577jRYArK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250080



On 12/11/2026 6:28 PM, Konrad Dybcio wrote:
> On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
>> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
>> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
>> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
>> the PWRSTS_RET_ON flag for USB GDSC's.
>>
>> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
>> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>> ---
> 
> Please fix this for all affected SoCs, perhaps at once
> 
> I believe this concerns the GDSCs that are in front of any
> autonomous-mode-capable QMP PHYs (which is not necessarily
> separate from the associated controller GDSC on all,
> particularly older platforms) - so perhaps MSM8994 and
> anything newer (or 20nm and lower), it seems
> 
> It also seems like the UFS PHY has a similar low-power mode
> ("hibernate", perhaps the same hibern8 that the UFS driver
> refers to?), although 14nm docs claim that anything that's
> not msm8996 should be able to retain state just fine as they
> hang off of MX..
> 
> I think the story rhymes for all PCIe PHYs that can do L1ss
> 
> I'm not sure about the tunneled ports and I think USB4 GDSCs
> aren't covered by this usecase


Thanks Konrad for your review.

I agree that we should cover the other affected SoCs as well. I will
evaluate the GDSCs requiring this support across other SoCs and address
them in a separate follow-up series once the current changes are merged.

Thanks,
Jagadeesh
