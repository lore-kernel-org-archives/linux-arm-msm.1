Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889922;
	b=wZP3NfMbOq9y0XDP2643KH8ltLY6GkHmQ0S2k+igVQmm4asxyZJ4/YtYXCcjYc8pEqFG
	 PP88H3hp10W1/5/xzia2Tp9qvryUufPCt+bqtYRsJyFIZLydvriqQwksvtXcmhMdd1vN8
	 /7Kb/flYOAQP22PL8+8H00G9mkNEfqrQDKluKCqC/MlMbjKm3OjaoXGStNw0iYjBFcduf
	 Mc7XzsxBVI7bLVAgm63D8Q50w8MtLb4PksjEeL2RFAhon3F/XCa5uYz4hwFrBnj2a53Ff
	 cUOrZq79Xh07LIaODirjR2/AGnGx17F+EBBTTM2Yc6IiryV3CYtkY/yQYE3MkwUkftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889922;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
	b=3TjauE75Gz40Wu8T2kH5wWuip6UGjKmspGMOXbQkXgzKeEAhax/V/0kdVHvMtb7QEzaK
	 dxFVv9uiOfbMRm+0DLu2zuM+pnPl7ZRElhKKFVn/nVfbfiJZ49g4/AQcQS3FOJP+N8y3o
	 RXeObrrxyXFW2S7sCgzqBsTSRx/BEumTSLiLWJQAPYPUqYqoPNtII93x0juVlXeBzZo+T
	 BxZzIvm2ttu9tuQ2RW7jcHOpEnfH/zkOhM0SvRAnjnat/laxf6E3AsXIKRuMaOaonNOAt
	 n7BHb6LwoghHP7moDe5ahJ7T7tv2mBz4sBsohL+Io+MQULwTSiDIB436YOPaiFKfsfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDoCBZXI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z94JVye1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73CAE606A680
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73CAE606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NDoCBZXI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z94JVye1
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLLDfap1665658
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:52:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=; b=NDoCBZXItUZzmQEa
	Zh7eZ+lUJaaTloYO1NyLfmJd9aC2/VPftCyCHLpdvFEBSYiPs/bEkx4Elpecmr4/
	KhF0yWz9nd7/QcVhg+eTgq1IOn9MVrVDb7XxMNeIa2U++ImWubIxctJJajtwle5d
	SUL31UJPIkk5VCLWp1k6HCVIcni/4EH5ejsxLbHDtmR4ndVRMDZF3PG6aJOg1RIl
	tWAsdF7kb0WYqrD85zuJJczItPTfmsNxTdk+E4VcvR5cbHfyUaTQClK96jCdF4fH
	r5+rfVqlJczGjCCO7JCx4o4lm7pXZQIfAXg+fuw9CyiWbMA7G9ntYshHj5Lp7PAG
	SWHU4g==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbug8317-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 21:52:01 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b7c13ed6a6so2351337b3.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:52:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797889921; x=1798494721; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
        b=Z94JVye18UeBJAiLmYgl92ePvEw6KUcbsRvdfixNSftG7unW6URANw60n0RkotDyVr
         KoTuZj7EKuxrqAc18hPtLUhlP87F5kJkDALhx5bFpT0gmfqOQiRXLdnKj/nEJJq3Br2B
         zxeQbLWAy0uGjUAxIZR/S/VyMBPLYxBN/bkdA7cDePGOCs53XnS5QrVjUBq8McRdxxTh
         9d3/J5LrZjZatufUDoWMYEPxgf9yGOxMJQU9fxKhubIxf1pEVcZhavHMWsn3b3EXvQUe
         wqJP43F6RnuURSIWCSBfLORr2QWZdS6PpikPMDcIVk34YXqhZYXCLgsM9APTRaqgHj0V
         bu8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797889921; x=1798494721;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oDD95rCV7BhhlpY3/okFe9W+sovWb6NlkmmAuJr4Kc=;
        b=kx/VJqlJupMPRA6oGR7vQlD/0B2bHRIn74brQjqsqVRlUz3Zc6tUi3QYJXdQk9m6Kv
         dsJZixh/0Tcx1OT3NqrG7iXbQiK4w/GkybFlIW0v4D8wbqhVY1akFMMuS9h7+q06vFMH
         jqyUGmosl9qFNQh7BVToXIaE6fLf8sCAzqC7qYQ26esILvvQ///Jk4c8PYJl1d9Dbx1M
         /DYYgWdvhRqZFXfQ6L0xcU5GFbTSMM45SgBVv7YoSw+cqMHj8y1Gdzqfut4qTUivW7Cd
         sEIxxvVshzVXGdDM9f5T3aJI576zReN1eLZymkuyv/VLfARMW0rHCFULnvmc4/RvtCSI
         y7qg==
X-Forwarded-Encrypted: i=1; AL+hErFKhbcfoJsp7YEgq9789K2agUYQIwwY3JsG7Hop1I+ajICuv1LgA/c48HRJrl692sBN5o1je8F/8YRtJdkI@vger.kernel.org
X-Gm-Message-State: AB4q+uHk41KI5Zxvz6teQO0TAI1H3Gj64sQG9Y4DQ2PLqkACTzBOUslf
	I/wt78/pq7Rnkhwo8PKiTEhKQKzTVxjHjBFLN+xS2YPQiOPC3g28uy25i5ZM1dYydHh69vNYfvR
	VZwCizewENuFnPR2FzMltA3zcSG5n9j919cJ3cdfvos4rmLIJ6uSN3dwejmzn8UgpV6Wj
X-Gm-Gg: AZFdTZf/sRW6Z+6BYefIkQh351N5bNVacFDioxOWoV7ptZ29ycflL5soNu8ulnMU1iA
	CVkcWm8Ac5RZtxKydYVkKdYCL1uJRvFsyv4p9WT3qXGzN1gGUm337cm8VVhHW6VL/5nhnIA0wJn
	Q0wyvX/CHfpWzgutC3Z0zMGPUxFnFqu//aPMRsEKoQEC4x+YgQVsfETNqLq+gXEn4vwXZ/X3QeK
	/OoYTtvlzNlt5GR5pPmsNlfJgQonX5tu5Lq/tpR/UM5MsH1A5u6/GBw7MRhX6TmX/1LY6tT3QnQ
	97fTX31St9T8l/8SqufP+4ooS51fCYdEyQSeOqVyGaZxpXTReZPJDvbGPUzhVmL0rZ7c4Lw+jkt
	5WJDd3tqvPGTzP0zF/ce5bfkSPC5RL1/9B8K4+1D1+Z9m6ROTKA6fFmLn+zBF+O3aaRKPPL924y
	CeCHl0ky+HeeFxxd1F4PViLmIhDRivaI0RJ4n9j+j688GXo59GXXJdAAg=
X-Received: by 2002:a05:690c:61c2:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b911a3d3a3mr5083937b3.15.1797889920494;
        Mon, 21 Dec 2026 13:52:00 -0800 (PST)
X-Received: by 2002:a05:690c:61c2:b0:8b0:a01e:2ce2 with SMTP id 00721157ae682-8b911a3d3a3mr5083777b3.15.1797889919962;
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2efcbc0sm38723327b3.37.2026.12.21.13.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 13:51:59 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: Re: [PATCH 4/9] arm64: dts: qcom: hawi-mtp: Enable camera subsystem
 for Hawi MTP
In-Reply-To: <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-4-7ab989575adb@oss.qualcomm.com>
 <20261219011611.77696-1-tyler.baker@oss.qualcomm.com>
 <c6dd0eca-3a18-42c4-a9ed-9cf01b13ff33@linaro.org>
Date: Mon, 21 Dec 2026 21:51:58 -0000
Message-ID: <179788991804.65743.408417373610376177@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-GUID: yJUifcpuZd5fv8osVWEs9Dv8W69kBZyl
X-Proofpoint-ORIG-GUID: yJUifcpuZd5fv8osVWEs9Dv8W69kBZyl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX78M8C+T2yMdU
 +nAuOAbB3CrH/XdTpd9vcrMncPS2Uf7G+vTBe9lC3c9ISgaUFLB4rMZ862HYnmz1SMzdXs2qMFC
 D6lbVmwDb5asj306jM61KFQprDGEm30=
X-Authority-Analysis: v=2.4 cv=R4KWitRX c=1 sm=1 tr=0 ts=6b299f81 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=6jbKIeu7AAAA:8 a=BdbA_NT-rPZY5Amr7QoA:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1NCBTYWx0ZWRfX7j2xucP6QegB
 CIiIcMVO3xtuY5um0i+S19pYfm+U6N4WbsgIIsb7DUTLGCSlPJzvLH/rR7t5JRhE2qnpa3zp140
 RJO2EZe7t6V8mkaj+Oa/ZRp+itWrvb/iqXvVqSrV6YUkDICYyeBSZAzfXFCUCAg0iIxsdTSSOdP
 NpuGDs8tUYPrWNRC0d4wUQyOqMRAJMUm2e/dLYYnwsAsiSFVwCHYVw6NvlwVDPZmofTLCyGeOmg
 28fGqlF+y+jHopnPeQm19xeXZ5/MVW/zXrsdyrW03LYQGyeaF1fbLmhYcsI+atANTI3THgHr44r
 BSZY9qSU9q76dJ34V0Zd/s6PsiFvPzZTVVZUi4XPQ6PvFLJ2/EhnQGl0iaEM/J1mScDDfx5Yiqi
 Nl4VORpdty1BbpfiJcTMskE5y/RZcE4Y7roDAyZ5Qedff+HPTwaN0KMV6Vb4kPh3721utoxbRKx
 y2SoEI9VdvIrsBRUkPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 phishscore=0
 adultscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210054

On Sat, Dec 19, 2026 at 10:19:44PM +0200, Vladimir Zapolskiy wrote:
> This is a well known problem, the working solutions has been already
> presented with no further progress or discussion:
>
> https://lore.kernel.org/linux-clk/20260331140142.892579-1-vladimir.zapolskiy@linaro.org/

Ah, I missed that series, thanks for the pointer. Yeah, that's the same
thing I'm hitting on the Hawi MTP [1].

> Like in the series add ".cc_gdsc = &cam_cc_titan_top_gdsc," to the wanted
> camera clock controller.

I gave it a try and it does fix the resume. The catch on Hawi is that
the MCLKs live in cambistmclkcc while the GDSC is in camcc, so I could
only add it in camcc-hawi.c, and then TITAN_TOP just stays on even when
the sensor is idle [2].

What worked better here was giving cambistmclkcc the TITAN_TOP GDSC as
another power domain in the DT. The sensor resumes fine and TITAN_TOP
goes back off when it's idle [3]. Does that sound reasonable to you for
Hawi, or would you rather handle it in the clock driver?

Tyler

[1] https://lava.infra.foundries.io/scheduler/job/733604#L2057
[2] https://lava.infra.foundries.io/scheduler/job/733602#L2026
[3] https://lava.infra.foundries.io/scheduler/job/733603#L2026
