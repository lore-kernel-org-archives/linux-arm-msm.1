Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246295;
	b=G23pMBvlGNj6tFclF2lXgyKDTVDdga3vurHw754WT/+DdxQQF3pOFZaedKrkJLCvnf7G
	 JoS2rIbIQF6LGpbLO5kQ9xcV0Fz83ab16PmccT0lUjqpZw/6swn2Ejnmm3HVE3JZMbl57
	 dd31xCk12Ny78IlIIqCs2Y7+Zv601/pxsd0d95ADKFKMaJJQa4ZgBy1Nuz9HZuimgKjxG
	 CsC4goomYARigu65pE2h6vt4sG0jU6pmULhnK7sMTSpK27Q0EbgPkDEzcGcTwVoI4A0Yj
	 SW9lU29Hpk9hcdGV8Gwf1EQl4FwSrw2CzcVxMpifZHO6FNI1yw/fUTdtCm7ZIte1kEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246295;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
	b=iVxEQ4yX1WIRtlCZynxvf91lM2rEiOwybiF18q3uKZELcn4/cFVLZhbihrKPDYvZDWSI
	 S3R/AHm14qLO0c87ureK1ZTJ6uQkO66FIWtiUNAbmgVU66bGkieL/97IdS7wJ1CLXbpJi
	 T0DlcQUt4OIP+0xCue5wVHdVLGU02KnBCoRdBceGFOkBWG34L7mt2tm8qwdDxfgNDFxyj
	 /Q2ozWIBFpHExhfLB2kndrRZ+incesV1r4iNSdAX3FiuHcn5/PlCy46MSAwQXBEJvqCiW
	 PMmLeSYhkVMd9ZP4c7498KKe57Oo09qe0K42NwZx40eh+YIj2nw3lWvFAIodSyp+4Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcBkezqE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBVnQYdX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D610606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D610606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EcBkezqE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MBVnQYdX
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEB3YmV1047265
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:04:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=; b=EcBkezqE0YJUw4cq
	DI+Z+4kiaUF3X+hrdpU8dFBqtXWpIDMhrmp+mPEXz9GQYgZWWgIXYbTr4vAWSBsO
	YnaPQmVbbloWEIH5qEq4qSfAWqnMmHVrDXI4Wi6Isz24e1KAlW3fU5znbuONf8lS
	kBqXkLbrbhtcPdb5+h9VyVhIBMPdhxcOZlLTW72k1A6fdpXnNW5gCKpGSW5ZQK01
	DbOCkcKIq1E9ufMN6sbphqreqETIbUP4V9n5EbFWUGK+qhAgmEYYvj2SW3EeJMXj
	zQ9IuelITIMMBMbOhzfQAJhE00nKINJORKRKsTEGYBSwV26iB9l+WLibLcMqJXW4
	+BDKrQ==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gr04m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:04:54 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f01e2352aeso76379e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246293; x=1797851093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
        b=MBVnQYdXbekWAoDKCXXbvOxlaeHqn2dMLWyzOULknEQ6sGAU1DdGuFMV1m+xdQ5V7p
         2OaWtpEItT9NpAA2qU5FMuFbVpTyYvakBsy40e7k0lYQtqSVB6VxkbNlWRdB69DFTUki
         pCnHPlhahE7Fg9YRj5AjM74HlyRAo8lDgsOhqZhmhGF4t9MIsbjazTaVbW1u2XnyjfZi
         VGwbF0zuJs10KQQx/2qrkrsDLhdTmgmPKyWzzOwxI3JyEiinIOLGAZGwf+PohYlG2xD+
         zNeS8LrNnXgNa4Hxt+6auSDD4S124Y6n3aGktROO6K4WLOBbEPSRJUB//g9TgZNS25v+
         pZ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246293; x=1797851093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2mFPqE0eHDekiSxVS/084OQHI8jZt6PbIxCn7rdyH7M=;
        b=yTY3GW/n6OplU1VDsOQr2NH6C8H17JAi3Xw7r199tXsHm6PEE1xfqEE9n0k7UkPf4J
         xPFAnAxXWMGwJ2ZBF2loii9kwtqzCP/sP770z6G2MiCt5MOT9Stv7nqWadJPqyCZgJ19
         JbxS2krhX8HqzF/in1ZHg7ms7r4BWDWsZAFtF2BXUX1FK+Ac2OL42L4fHS+cBvXpZ3Vd
         /RIkw3zJB8ZJSzbW65h6DKCGrgXKdsJxiDp7x5IlTOBK68AQTp+BNNm3+nPz0aibKG68
         B+5J8MdCyc946cMr7W9RdprATyCyKp1aa1ca8WIyfmffBrdDqzjEkvcuhmXStZyj5BPM
         t9vQ==
X-Forwarded-Encrypted: i=1; AL+hErEhmgEO0gfKDljq6faSSgVazDUxR5dDF4w3yVK91YHgpxbf4F1bbf8qMG160bsMx02QwPLYO4hRuSvT+8qg@vger.kernel.org
X-Gm-Message-State: AB4q+uHvXUmDY+wZdPotCsclQ5I+0UH2VmAvlqrSiE87NBuLHbYn3dXb
	MMsv2GmYup06a1joI4OpFIt85xabw2xhCHz7BHu80SnwexdgIgN6CmWDMOgH9fBipKuIZP77mLi
	DNsA+Vu21qTymADEj6fjm3/Hb31MTkTH7EEsvqcy2U2XrJ/oxcqXI/oH/JvngGjBPpgFq
X-Gm-Gg: AZFdTZcAUY9M86Hqcq6jh4qV/Ql73hMHpXsxGsEW8SObPBi3XGRI1zru44nHnfQMZDd
	ls9AZ6Hh/Zfb6vezg8w91y+Fjk94TYy4VP1bpu82CTzg8noEdmDHm1Z2dOcIqPCZMCkKSkgH3TJ
	bcfJe4fu44sH/W9FX/a+ZXXckO75g/Y3rXN38EdYv2U3KhEVspFcyppJGeQZ51UyiStBik0U8K4
	fWy6Bimy97vg2cSZ/aZfxzXLJD8DSyOnf1rKQyK2ORUBeMg1LePjtnCkk6DGMNNYapzYAOWJ5Zq
	BN+yp63UASjC/WJ46xC9k6RvO8ZM18iA38Ryv2snxrw+GZlS4bCtmiHaZUT7MFRzfukIL8UOy9n
	WorzsZ1S7EHC8fa4axGYBlO9Jvvu7QRRHUGcZwq/OPBcBbIkkWCjO922hIUjAOhSFk2VHjJ4=
X-Received: by 2002:a05:6122:680b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f17ca1eaebmr3085533e0c.3.1797246293002;
        Mon, 14 Dec 2026 03:04:53 -0800 (PST)
X-Received: by 2002:a05:6122:680b:20b0:5ec:b437:e670 with SMTP id 71dfb90a1353d-5f17ca1eaebmr3085503e0c.3.1797246292534;
        Mon, 14 Dec 2026 03:04:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560178938dsm162057266b.15.2026.12.14.03.04.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:04:51 -0800 (PST)
Message-ID: <25bbbc2c-8f13-4e43-b871-57431ee7978d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:04:49 +0100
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
Subject: Re: [PATCH v2 1/2] i2c: qcom-cci: Hold a runtime PM reference while
 halting in remove()
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
 <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-cci-rpm-fixes-v2-1-e8a9a20df636@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfX6QzIPvmBGctu
 OWk3iEomxG4nvFiXXL2iQf4BGN/ZZnFWGHYPvMzESchqAk+rZ7kJTAn6ZOvwVrv8uyc1hJGzl8x
 kkZu43AIMVfiyef2eVA6NjQEqLSz7ro3Ag1S/FhEt2sfRWtC8b+cAnJEHL0U+GN5MTWk1tVL9at
 44DUXOHp8eU96Udqw/SNyjxTTA66oGpUrennuoKaquYHrfEHexVh4IjOOpsglMkV3TYCegyjK4t
 /lnuu+tNEbX1DLuJO/MTyJcaNWgoK09GjaZiklWLxR9ZMhykgyLBh/BP1/2Afn1fL3iMcSran0x
 SHr+5XF9xI2cytYMGhsQ5An0T1Rr6iQuSWUpa4fJNYr5uhIU0+I8uUdMYicJh0zKK/LMW4oDUx8
 279JR0S9LvJq1Nba50qomcHKazE7l40BxWGTLdL45inTOoPX5yIZD7bVVBIn7/p4JKC4YoMUVZR
 IhDHhPbpGgGkI/eb1cg==
X-Proofpoint-GUID: QX4R2x4XK3HrkRHXhAuyBtTBov89oBef
X-Proofpoint-ORIG-GUID: QX4R2x4XK3HrkRHXhAuyBtTBov89oBef
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1fcd56 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vtxEUVkT7waMBiOsAPUA:9 a=QEXdDO2ut3YA:10
 a=ZXulRonScM0A:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MyBTYWx0ZWRfXzUPtYEGD64xh
 l05SlrOW0bKPj5qx7IDwWsf43dQQI2dmDd2tNs5rNH4leleMecG2HDy5/nAEnUrUw4+sOK8TU9n
 sakigvlv3o0r17HOg3R86xjJDNz/XSs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140043

On 12/11/26 3:16 PM, Loic Poulain wrote:
> __device_release_driver() drops the runtime PM reference it holds for the
> device before calling into the driver's remove() callback, so by the time
> cci_remove() runs the controller may already be runtime suspended with
> the CCI clocks gated. cci_halt() then does an unclocked write to
> CCI_HALT_REQ and waits for an acknowledge interrupt that cannot arrive.
> 
> Resume the device for the teardown and drop the reference once it is
> done, skipping the halt altogether if the device cannot be resumed.
> 
> Fixes: e517526195de ("i2c: Add Qualcomm CCI I2C driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
