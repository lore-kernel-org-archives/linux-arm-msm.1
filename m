Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736028;
	b=nXwvzkEX+hguDqiRMG6yvTAURSCDf6ddD/rH5nX5sOuHsmJWnZCBXu17z3P0LNVIjUCs
	 ujlu13LPWbIoPh89hMcmeVd5B307/4R5xU29w10EkhfnVCKpCuNQvinDwerBPNglkf9p7
	 BkrHh2ERLlUf0tku2PRnDKh5a+qLvdU8VNDvWr3uKYHT7i6A3SQ7G2t1nkJN7Tz8Ipa04
	 LTVjrYAwxKBAjpIl9+EtquSFLzW4p+IJHWnZ+DUWehEGGgwHgDhCy7ltqGI7l8dqmTzUs
	 LwkiRixEpX4sktqIrsrhGzj1YA13vcv6wNBOQorP2QYfJLrdtF8zWZK0wPS+KhfD6tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736028;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
	b=ZWeUjI0sZhyrpnfiDEQET1DW4/ih/AcTAMQMBv+5WQYmK5003zMDQz3LdHLcwoherAaa
	 RlKAbMhwhxXFOpFf+J0MpoB1ZZmIEID5ODMCWaLqMQjLyhhP8RK+G8cikeQHO+fp8CWba
	 Ss764IdrmOdJANaW62pozXCHbV5dQQ96gr9RaRDL/PJuK3F3o4/42GhpCAF4UN46RRYjE
	 TADYIdxykwEVCelcbuEiOmz/9YbVemG9qaWBRYNeSF/5+NVxUBtyw979uQfM+iFpSTCqg
	 aR634wo/veNVo6+JfWnnOKHEfCrpa4V9zZqCmNWnaxv3noV53fkAQMXepBa9P1WORhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRBH0Dsc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ey6nKka9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB30606A32F
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB30606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jRBH0Dsc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ey6nKka9
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8DB7Ps884602
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:20:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=; b=jRBH0DscN3MBLKs2
	8sVRkIjBRrsHcRehZjh/Lmc+/RBHoeYd9Fp/FqC/cNRFoR5AAX5pPH0U0FVNYw+R
	bKxQ1tPKghJ/opMeCj7sdXnH+RD6tUYTsnMNPVh8SUgn3bTKVrv7P8f5Ox8ZFSdy
	26MIpOONnPOqDISCw0qDDJf7d3cVSD/em7Ejz3Jaa+0CY8ytS8RWYu5UBn9bloxI
	o3IOhYQ2PD3mdDgOE0O00WhLbWE5RSdWx+aZi3ZURAL1ask/QCKnjpl+7U8K0wyj
	HOlDNcEMU/uvhaYuq5MHNJFG4aCsMTXw34x/iqr3v/0sStsK1QfSib3Z4SEGby8y
	PieszQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7yh191-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:20:27 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921d9a3a6edso90939706d6.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796736027; x=1797340827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
        b=ey6nKka9KP0eXA1VnA/tfjotZw/dL4SCnONfxifZlQetmTYByiXLhXXQ2+tVXlnJQ9
         ETsDFFspFjEuKrONgYUGO0NhF4O9H8B/eAIdQ7cc7CKfY+pZpb1twgGw3qQ1993stBTC
         VLGMyR27Krc+KcJjn7NIKeWI4RLWpMvMdrBX0kpzQugJ2B7wuD4voOgV2OKcC6nlGahK
         PIBZfedWHziUPKFGsXqckHkxK/KiWoEi2n1nadY8Cpc3bYCP9x6y/wr6Ut13locg4ncG
         ya0QUOP+Sx44ZN8Q9DjFWfmGA6GhIckdk7GAHoYrGu3FhKirZxnqQpZlZAZQC9Zf/fd1
         +hZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736027; x=1797340827;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fl9l9oT9Ftqp+X7mmuYjcnO/xHnZHVtUj4+4GYrfGSg=;
        b=Xe0W79cGoYYytiN4tApKyN1PX/Pq9U+eGonFl5fa/xRL8D1/GGxh8RNAn7rFU1fENu
         YBNYx3SKyRD5btmmXdX7/hsTsoNGH5nvUJs2frtCBq7WOqrS8gXFpKjvYB7wCju29Y86
         UBOEfwcejWRdYNLYKnK8BUIq7UEmMHC9mlcfktFMR/MIOXkf43zqFYFKJrmUjDTchfLv
         ThIwo5kFNRgl1F+p8VrSMcR3DGRDtM8Qi+S/XIildW7cD3qlOesgY3LkS41A7a3mmBVQ
         l00E6M0PVYp/RYbhyWlnj/7ZUihvlg3SsZETBbyXpVVdFK+4nDDpLK7Ie2SJAEY939Df
         AL9Q==
X-Gm-Message-State: AB4q+uGCHirP+qu8Us5yL+k7lJtXcwVj64ZF/GEwbkunOT3PzBuYNTLE
	QOknSRWJXI1vwhCLNtfz8h8uYJFqaQzGf9Vr41oDadCQLUkVyiQ4DEOptTCi0dR+ZClD9e3RBN6
	bglUqr9A5CwhysgoI8o++sxOHipbA5X7wfLObBQPa97/q5r7Ne/EcFdp/W9smzDDlTzSi
X-Gm-Gg: AZFdTZf+E1Ybh3jopOKn6mXpxyGb0PUdVdgOU//zIcaFNb+qQnwPfl1P1PeBL2ABH0z
	acH1oByaKnoFvan4H5yNU6k3/6e102maptN7KetCg301iZPQmoe2Oe4hmMWfidtrkM+19VpXUTr
	USU+fwQjrsezO+oZQomxGJs0lyg3FkbY2cWu2iXEgcMtKkLgc2nQiByoP9BfCQvi4/vr7fpKdrj
	d7Rk2mZAsiM4FEXHcf2+YztDc/cI1NZcxF+Rpd1I0vdqGNayGHh5gW0SqK1l/but/J4dV4CqdXq
	Cf+vQY7xsADpaayWBcROa7FiNxBq4r0oQsW0d45DtJ/iA7wxhRhuzgs/IeJkY+2MQK1zDj2t2j0
	aINabzrC2+uzPLTJI4iv9ftBYevfrVg/Lnee7UMbcjhzQD+nfEuGekpdDwQ45Rek3PydfplKJdD
	ha4FihKOLwjlfLrjmXMoI/CRpHAqeI0HSGJAU=
X-Received: by 2002:a05:6214:238b:b0:921:decb:27bc with SMTP id 6a1803df08f44-921e2453904mr188092776d6.10.1796736026332;
        Tue, 08 Dec 2026 05:20:26 -0800 (PST)
X-Received: by 2002:a05:6214:238b:b0:921:decb:27bc with SMTP id 6a1803df08f44-921e2453904mr188092106d6.10.1796736025657;
        Tue, 08 Dec 2026 05:20:25 -0800 (PST)
Received: from [10.111.160.67] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05a0d57sm115110786d6.32.2026.12.08.05.20.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:20:24 -0800 (PST)
Message-ID: <d2f33f3f-b586-4288-9cea-f0acc671f39d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 21:20:18 +0800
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
Subject: Re: [PATCH v4 02/10] arm64: dts: qcom: x1e80100: Add CAMSS block
 definition
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Lloyd Hazlett <lloyd.hazlett@gmail.com>,
        Liviu Nicoara <lnicoara@thinkoid.org>
References: <20261208-hamoa_evk-v4-0-dd77cb623734@oss.qualcomm.com>
 <20261208-hamoa_evk-v4-2-dd77cb623734@oss.qualcomm.com>
 <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <23a31075-d436-4ee3-8733-9b32ff8644f8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXwc+zAk0f2Ux4
 VRAkrbXrob5y+9++nVlg8+0UoY+6W/8tGmT0yceXxUzgVlzZRfqN4311CJhvmnQnsiIau3sjAJf
 YOaqgj/KwOnF1z2OawMdd0Kk2WWqorsptJf8AhS8QQyuHLdebIKQ1J2W5mWq99Kv0j147NxpdEb
 M8stZhyDbIJrelLRyXJXJz1g+KnwEE9jdQIa8d+Asvs6fxF33X2DX1ZmyB8oq1TlEwgamIO8wUV
 R3g9GwxVjgLrAOeQcm8kket9OO/x72PjY8qSMPAY1yP28FVI/4qGPYuJSYNIVmO9+s77NuyzVcF
 +n5lO8g9dd3Ixz6CAhSIw4xaV/MtoVSoYTufKbTWaRl5s8UD2qwSupslD/cV26dQxwmR7Kxv6ja
 fCBHcvE5SBc4GefU3KXd9NwTYk1yMVDvWIGsnE11m3pLrhYc8PQQd4K9/PKLJ8SPRoK9xyxkAXo
 N2UybuoASVf7lx7c86Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NSBTYWx0ZWRfXwhZvaPwf7j1Y
 Z8Zx3Tmg82IeiPwTI6f2D00MUdFj+sEVPpAhE/B6ZTEtFJRPE+TTw9y65gPJgqcKpY/0LxH8E8+
 EECgBa1Wf5qhkhYmh2CqlyfmeHKzH/s=
X-Proofpoint-GUID: 30Zd66fKbVFBhz-6zvS7AG0QW5MMZaST
X-Proofpoint-ORIG-GUID: 30Zd66fKbVFBhz-6zvS7AG0QW5MMZaST
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b18041b cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=pGLkceISAAAA:8 a=KOsBq0R2AAAA:8 a=EUspDBNiAAAA:8
 a=P3iI9iZXIdoXVCZyqhsA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
 a=cvBusfyB2V15izCimMoJ:22 a=p7IlednmDx7li90OXeev:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080045



On 12/8/2026 7:52 PM, Nihal Kumar Gupta wrote:
> 
> 
> On 08-12-2026 15:53, Wenmeng Liu wrote:
>> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>>
>> Add dtsi to describe the x1e80100 CAMSS block
>>
>> 4 x CSIPHY
>> 3 x TPG
>> 2 x CSID
>> 2 x CSID Lite
>> 2 x IFE
>> 2 x IFE Lite
>>
> 
> Commit says 2 CSIDs, but DT describes CSID0-2. Should it say 3 CSIDs?
> 

I suspect this might have something to do with the VFE count, but should 
fix it anyway.

Thanks,
Wenmeng

>> Tested-by: Lloyd Hazlett <lloyd.hazlett@gmail.com>
>> Tested-by: Liviu Nicoara <lnicoara@thinkoid.org> # Dell XPS 13 9345
>> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
>> [wenmeng: use RPMHPD_MX for csiphy4, which is in the MXA domain]
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/hamoa.dtsi | 370 ++++++++++++++++++++++++++++++++++++
>>   1 file changed, 370 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> index bccc5781a76a5983c44a174d71e17d2ab848bbff..d941c1086c47b209dd87da1c16a61f0e676c2ea6 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> @@ -668,6 +668,50 @@ smem_mem: smem@ffe00000 {
>>   		};
>>   	};
>>   
>> +	csiphy_mxc_opp_table: opp-table-mxc {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-300000000 {
>> +			opp-hz = /bits/ 64 <300000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-400000000 {
>> +			opp-hz = /bits/ 64 <400000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs>;
>> +		};
>> +
>> +		opp-480000000 {
>> +			opp-hz = /bits/ 64 <480000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs>;
>> +		};
>> +	};
>> +
>> +	csiphy_mxa_opp_table: opp-table-mxa {
>> +		compatible = "operating-points-v2";
>> +
>> +		opp-300000000 {
>> +			opp-hz = /bits/ 64 <300000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs_d1>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-400000000 {
>> +			opp-hz = /bits/ 64 <400000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +
>> +		opp-480000000 {
>> +			opp-hz = /bits/ 64 <480000000>;
>> +			required-opps = <&rpmhpd_opp_low_svs>,
>> +					<&rpmhpd_opp_low_svs_d1>;
>> +		};
>> +	};
>> +
>>   	qup_opp_table_100mhz: opp-table-qup100mhz {
>>   		compatible = "operating-points-v2";
>>   
>> @@ -5823,6 +5867,332 @@ cci1_i2c1: i2c-bus@1 {
>>   			};
>>   		};
>>   
>> +		camss: isp@acb7000 {
>> +			compatible = "qcom,x1e80100-camss";
>> +
>> +			reg = <0 0x0acb7000 0 0x2000>,
>> +			      <0 0x0acb9000 0 0x2000>,
>> +			      <0 0x0acbb000 0 0x2000>,
>> +			      <0 0x0acc6000 0 0x1000>,
>> +			      <0 0x0acca000 0 0x1000>,
>> +			      <0 0x0acb6000 0 0x1000>,
>> +			      <0 0x0ace4000 0 0x2000>,
>> +			      <0 0x0ace6000 0 0x2000>,
>> +			      <0 0x0ace8000 0 0x2000>,
>> +			      <0 0x0acec000 0 0x2000>,
>> +			      <0 0x0acf6000 0 0x1000>,
>> +			      <0 0x0acf7000 0 0x1000>,
>> +			      <0 0x0acf8000 0 0x1000>,
>> +			      <0 0x0ac62000 0 0xf000>,
>> +			      <0 0x0ac71000 0 0xf000>,
>> +			      <0 0x0acc7000 0 0x2000>,
>> +			      <0 0x0accb000 0 0x2000>;
>> +			reg-names = "csid0",
>> +				    "csid1",
>> +				    "csid2",
>> +				    "csid_lite0",
>> +				    "csid_lite1",
>> +				    "csid_wrapper",
>> +				    "csiphy0",
>> +				    "csiphy1",
>> +				    "csiphy2",
>> +				    "csiphy4",
>> +				    "csitpg0",
>> +				    "csitpg1",
>> +				    "csitpg2",
>> +				    "vfe0",
>> +				    "vfe1",
>> +				    "vfe_lite0",
>> +				    "vfe_lite1";
> 

