Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131308;
	b=Qi3QHaNLqXpfMKiCb5LsS5aDxRXKyi02gCEDChLPlpzXqZ5NZpPl112cNCrr44SFkmfW
	 258NDywJUWmQ70hr8Sqtcq+3DPKEtQFw52INdnV4NMmx9AuFHu9XVTLpHPqNcbhnncE42
	 afY+q/ynxvhZWI2KdNmkk5uxb/heGK3/yEA3NWmzlNKOr0gyaiL01befbcCM430VttIkC
	 pCE7W+G+ektdBKhjMes+v98g8LaRJC4nKjnAo+jf89J12+n4MJVqxVzeCUztNmcBUcdft
	 RkM/5XSP9tKA/JxRuhoZIcNpujWrN1REVIX/NtOpbf/ji52Nc86r+nnrBpRP8q5uC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
	b=t5oRVAP84xfH6G9qc+f7ke2gafY6D/vubSv3RxbsfC2jgUz+qwpu8cZ197evglBLzDwG
	 G/oF23Y0FAVRgisMyD7YB933bTOsujmHKBjt7i24gPJPW+3OWgHZfRZ/ubH00G0xLB8Kl
	 6SCaaV101tCCnLNvDNVdm3Aj0jTa37vvibmy4I18UewwUUhNKT6oMwZLnLTE9URollXOU
	 dXieH0eFFTQ3/N36jKA3Hk1NdavYBi3hlJal2FLvkd4Lse89AHVhGpjEbO6AJDyLHuNwq
	 kGQGJJ5rpCVrQbj2rsib4fwKMXrFBguBCMVDdJ8ruva3Nb4LNerezy42nTxcKiaKLiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2594606A32D
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 13:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2594606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eQ0da9qb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YZSr92B0
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1MOE2654697
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 13:21:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=; b=eQ0da9qbtPz5sEPr
	GhuIPt3z8c8l9Y7j+YVMU9e7G4HMi6H7MHzH9mNnlu0qXZ/qeognhhhtPkgYgxaQ
	TThuWm/JtrAYhlI1zEkm5v+/4hiUfcElTgjAMZh58FMiy1LhJ/urPUmI1fyYsxQg
	p36kvIKSnwyiXAjU4lc9hK3/INPKyemv4Ofzt6VOnrj02+pVc9Uu2slszo2grpdk
	7T0l9yT/A5BG8NB7T2Z2dtTQSOpYKbgDlXrTqogTh9ZspF2WOpjdTL9qIatfrtS8
	xrvYW8HydPpN9pO11H7TIzDAH/fwZszjF1LZOQcHJ25XPR0WUbTqIPUUgul5BxRk
	eDocXA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62gnt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:21:47 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5edfa7703ffso617822e0c.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 05:21:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796131306; x=1796736106; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=YZSr92B0+8/tNXzx9idLWHXqI0Di4yqi16qA4Jh0MmrRIcaHHzypGDsgQp4mPuOT4C
         JjKVaw+sICvqKFphEa75jhPbD5M7XIT76h+KkBnloYXPq0KVayuWQGkFOlB9grXlcar8
         n95d+OowmIue2XTtN6cx6bMK6bkr4Wz5zY1bbEnHoenS7tzm/vpywCWJHh7ekvbCqCy/
         +Yn1O82Eur0uxpqJV2j6KT9YAu+6zNkSahjhTr+ife0QB7ZsFTpGmTwvfkkZXnirk/Ai
         re4SBqX78DMDZNJ5Qj+6bUruTOC5VLikHtrTKDkL8kqCrLfHr8zEkIxhfavCcGPtthzM
         B0VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131306; x=1796736106;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GegIzo8PdSd7O1g4BO+6F/WNgMHKFn3mKqODycVKzmA=;
        b=bkxXD9iaG9ZPincHHwDmB0Z7iGgr14lTA40GeHjwBlzJmYb+tIb+R5bFQ05yR2IetC
         LYngPfWgdnf2chGdGgRiK7Z54Gimn7TadVm/+L0F1ZaX/I/uFI7Iki73G51z/pN0UgSN
         NFRUBUMCwm+lsYPTjvTkBVyvwrysM+UwowFWmC5sI+dZLG7u9hxXpKqx7lvjzlQ1knTD
         DhH8PCPbEIRb/BtlCzgm5iRiXzmUyQibOyIDWxzUL9AXnw+HSs/0rzNebgHbw4eB2sSX
         1FgZDdGzpa9qdLAqjEE3anlV98TmNIYQ6mTWASJTfVMo/J8w5zPi2sUqDF6cUgNq+14o
         o3og==
X-Gm-Message-State: APuU4Z/uRfN5D/d+41V2RA9ejSDtKZlrcek1l+0idY1FAfexy4NAGqk6
	8FI7J5kYubvo/eNfJfqpQQa5AhaY11ZaATxN9WvrYtxyp5YLYeNeK/I0abzDWUArt5RSAFXSiB6
	IZXJZnHhuBqZrBC1V/JLO69wlwVEPUge/ZWHwZyYfIDvW92NsFtSb86SNYrlsz/VEJv7V
X-Gm-Gg: AZFdTZdu1j8r10j27pFKkJR5TnGNy9OPHaXhbL4/PDD3khmRZDF1Vp94At35Nby1oge
	yN5hBpymFrPZx8vwDbtrLZ94sGGHJH9Fj+NpmlKM2iJRLvFQ5R17WEbg8YaY/Z9wOjUx+yiWL5K
	3cPBzaut4f/BKyeTNVpDAdCMjUoCS+Q+zTBVn21DwCIXutKEA3149647IZ9nL8J6DdE+Jmo2bm0
	rGqsUG8spQu4WIBdU+3ehp7qlDSgfnmKFPufzcvfi2beXWi+D26yF8dCw07JOHBAgVCYoT7IZKT
	c+gUOj/46gbuhFCoNGbqWFmvBA2crEDko8PcQ1cuAWiMgZIbx5zL64r+HR4OgOZsrEJNj9lcLTx
	BkvFyW/9mIN6U+G8aQEv2C1IxvMUN/591VTBSzvSt8NICuF4mvQgn/yk8iAuhgrRXqPmlEQ==
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223707e0c.3.1796131306243;
        Tue, 01 Dec 2026 05:21:46 -0800 (PST)
X-Received: by 2002:a05:6122:6846:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5ee8aeb50e2mr28223645e0c.3.1796131305748;
        Tue, 01 Dec 2026 05:21:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c32313f9a0sm5235530e87.58.2026.12.01.05.21.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 05:21:44 -0800 (PST)
Message-ID: <5f74fe6b-ecf0-4efe-96c0-30244841e499@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 14:21:41 +0100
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
Subject: Re: [PATCH v16 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
To: Sreeshankar K <sreeshankar0910@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org
References: <20261201-sm7250-v16-0-ff2a373e16d3@gmail.com>
 <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm7250-v16-5-ff2a373e16d3@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfX+iVyY/7fY7cz
 sANKQbumLSe4D4alhNecXWBdESHd8wFxEt8nYKG3nbMd8L0oHYA7E1jeqpBGyM2RMLuMs2YNXCN
 xT8ffbP963WgvdfwAJXHM5M02YtqMcw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MyBTYWx0ZWRfXxGL2qEC9HcXi
 f1V+l1B6veprcy2k2kMqENxRzmlf5DquhBGO9FU+VmZDz8+zwIpipm/c0FzW+6Etr1VJQ1NUL2H
 67bPQWfPbt0lZ1ZQ0E5jvCnmsY+Y2Nz/uDEavACVJRhEN4vaMwt78tOSERGIQv2wvjslcvA4qLY
 BWVEQhVlmaUv6H4Wn3zbrrFEJ4M47BI1itWwYjrR+HTh+qlvLnPCLHx6zwhFBB7EDHQLhewO8k+
 +kJhEIBAFWu0DtkLAfiVnyQgYF8/8PI4M0t1zBNE134sweoTzwgSPVXUkAdggNEVmTZ9/L32si+
 L6KPa+bx4khmLjNP3v29zLex7n3fYZ6VEseDQ44yR2EmvcGx3BmOxsry+0TB+6ixxDitRTxiX8W
 EjlLBh60gngmuf0VlIhXEdBabrxFtRMa9bV5GBSfa/k+FX67wunDpJH8a/czUSdf2fIXTXrr7Lv
 FxSNZJ/5NGh4WIR1eQA==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ec9eb cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Q4R6WLpK51wB1Xrs0_kA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: 4EhfgiOhAFtQ2EKtc33hIMAjLoQBbCu-
X-Proofpoint-GUID: 4EhfgiOhAFtQ2EKtc33hIMAjLoQBbCu-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010053

On 12/1/26 1:37 PM, Sreeshankar K wrote:
> Qualcomm SM7250 features an asymmetric 6+2 core topology where the
> Silver cluster consists of CPU 0 to CPU 5 and the Gold/Prime cluster
> starts at logical CPU 6.
> 
> Add the SoC match data defining the CPU-to-node mapping (CPU 0 to
> LMH_CLUSTER0_NODE_ID, and CPU 6 to LMH_CLUSTER1_NODE_ID), and register
> the "qcom,sm7250-lmh" compatible string so both LMh cluster instances
> can probe and register their respective DCVSh interrupt domains.
> 
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
