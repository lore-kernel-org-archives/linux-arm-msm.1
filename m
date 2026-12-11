Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998606;
	b=jO9kKWALZMny+imjMesJS50MFluCiSYbR28H65BRBHvq0+i4k2qVl3asjRNE9UCg4Hpb
	 AEKRfyIrlxCS2SoUkZCGTn/aGDWCLT1XQoZJs+Zb5Sv0j8dfX1Utlw0J8E1AJ4LLYkWER
	 OiPYCEzBTVClZQde53kUBYnsSY1/G5lXm6ONW0oAEY1MaSPVD9yInIMWQqNesogbPxy3/
	 pac8/r3Sl/JRhfva5io29nH6qkgFU2dUlbDo3fnUgwlzKfg0ceFCL2qr6lnztKi6/KAUn
	 fSIqQaBb5DgkCdUB1tFdGwBEKnfTeVvcNpY5AspxNg2x69O9pEYDBfodf/KWFs07o+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998606;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
	b=FRAougd5WzX+x+O+Otcmi4SGTsHqdKix7iCnpCwXlddx5g37FO6lIPqrvmZCfirMeqTc
	 PwCo7PVNEzXiRuXBLHmbSwn/1sGjeNKMZa68FrH/f4B54qucB/LicW9puA5Osy91rKMSm
	 bqM+NcvOZFFAuOlu6eI0lG2EMGerNZ4phvh0p4K+8CsDzS38YYk47sV3SKEcquNU1tv8a
	 EhZ8ETBjYyERKindxNF5lr+eHeOJA6d9u26Gm0hnG6LhnLk5GNaiZSKuP3Onqt7mP7x/l
	 uMU3YiN71A9+Yi705mVzZMwwXYIiEerRQkkDln6rAGeOcFanNxQ8SE5w1A7soOD5G1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fh7usttr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJn+qm8k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40A52606A32D
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40A52606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fh7usttr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CJn+qm8k
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qCHR3115205
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OkL8+slGZl8YI2s6P0lH52
	Oe+l/z7yoj1rxghIic+Dc=; b=Fh7usttrV671tXaFYZFX9SOse8OYiT0N1fOQkR
	helk+VkuT9i0cm6CEo8AJJqxRN7T+ZF2ZsKv8Niqr4r8At/EqBMOq00YA5Q9U5eV
	ZBPrhpucMOXfXHp6yeTIVpXPy6AD80o1hkunsPB4tDw4tQuoQRVPg2YV23e05eW9
	wz8h7iNlvyqCoqhoPusKEkUfvXwmlu0dZSuc45MRWtApSWin5OrfKmYyply5hMar
	sKo9CMEUe08ESzQ/pAovxVJEAlZl/mgLV1+rmUV1mH1tkrv/Rbd1GBTif5WCwe/C
	FR3KrvFNYX06tqY1Px6L/plrYXfeYWC0VIjQ4k32T9bmo+0A==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htk9xa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 14:16:45 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so794064241.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 06:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796998601; x=1797603401; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
        b=CJn+qm8k8xxEiLpTUMvCmHmyGe7hUTzyJF8OwifcnAmMzmXCrUTRZsWOS5ZDcXiNny
         nBFaMiab1ZTgHPTC8QibVmoqHwEjvIyCaeGF7RYjLVy2sEXTRnM+OAmQRcolCzcs1whF
         x9mnUM78e1M8jl8lNTdkU6y5SctFALsKG8AoesiqzP3VU93Q11xU2nsMaSo9NltaREMO
         XOoNyXwaWrgUC8ayW3EKS7Dq0Cgq9Kl3EsA3RW8okP5EvWccA0WpTSviVwe5FEVbzbfi
         A7Gv4nNLje4+ZSwpbr2pZ0BJO76+rIMVv8YolhJq2FVOB0dOWPFt2KfE48N05EAq9Qyu
         5GiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998601; x=1797603401;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OkL8+slGZl8YI2s6P0lH52Oe+l/z7yoj1rxghIic+Dc=;
        b=hWWGWkr8rik6YhmYRg9B4yo4eMdVtuxVIPjemMU4a9uigXjnuMZs/+s8wlxBtH6iHD
         DL/eNs+lPBv2cCa+H6X+iAxx7uXqc2rWb6HusiNNTj+LCnj+KA8FhVjhQd56kvjfrJ2V
         ns+OU1/8mWAhlSrJMHjBAJMW/Dkcxqq0rP1Bvn4ppSAnTTGAbpveBkWZIRQGh8pTAfBK
         ODdiGq65WZGlDL/q5G9tZNVFEXCuGrTSVC7i3PLz2XScRSkKTv+ns8VHwmPOiI3MvWgz
         /MFAIqnnX1Gcrml+XYoBmJz7fCFvcIi+2L241QpQbZ6uECPwTOyS8H36rN1iPGobrIld
         qjuQ==
X-Forwarded-Encrypted: i=1; AL+hErER00z71mUOaO5wHqz2eKS7shkWiQlua55Hw2h3KV3wztAKpfPfJssZ+88gvQeUoGV5Nqb5uTMxBaL3hAGk@vger.kernel.org
X-Gm-Message-State: AB4q+uGnVEYnyS5qRfwNo4+9ly3xsoSVokxKYPHUdRNLel4p2p5PisDT
	sAQnFJd1AIyWN2pgluLttFI2Hq1PN3+phSSVKjq+gyBCx0PNbT9YYowYqdGDQJ3ElMWIk+WLXT4
	X8mX3cB5fOY2BSDbXPh/VPVH57F3iwObNl7HueNFOa3n0TnxCQ5bYvcNFUfZyuh77zXzP
X-Gm-Gg: AZFdTZdTTG/egdAg84zK23FmmT/T/XrhX9Dy6phVTESxH3cE+aUtXJ2dnGAoMfwbiM+
	8uCMwXpCrv9IDIy3S0KAUhiC+L8d6z4p1WJiCoEnpceeW6q+wYfQyfwSFmqGkAdIlR+oWwLkqTP
	vvRIhy5Yr8scxtyxsIDdzH9Vt8mG6C8Vp5XEMK1PU81K+s6c5s93x9wQnolxcEaTpj32oYaJHOw
	Ey0fELSf37o6mqUjAsdCPbaOP6wFP6cC4Ixn0jaArKSmqtFryAqXI92ueI5ra5fJo/sXiK+Txlw
	vothFzD5s6l4mOpaWv+xnWdV0F/qeUOnMfOGEdfjdK3m78ld/xxhyfdw5k/NcbmtXXiWqLmmwUD
	65A6S5P7ukGoReFxC+hfZC3/NI4eNdTjyH0nNWwwHg9BGNq0na+xuLuuBqqzJgaOamFbzwt7w6u
	z6N99WWRrz5AogAYWKeO4oz0Nm/0qU/sR5hzJflmHxcx5OYNlCExkRc50Tz2uXwC0vry6IQx8zY
	dUf5cz1A8VJMGtoU0ePIJkr6AVCCX6duAVVxN0=
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr2247578137.2.1796998600656;
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
X-Received: by 2002:a05:6102:e12:b0:7d2:8999:7393 with SMTP id ada2fe7eead31-7db72d7741dmr2247559137.2.1796998600214;
        Fri, 11 Dec 2026 06:16:40 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b8883sm5952145f8f.56.2026.12.11.06.16.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:16:38 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v2 0/2] i2c: qcom-cci: Two runtime PM fixes
Date: Fri, 11 Dec 2026 15:16:35 +0100
Message-Id: <20261211-cci-rpm-fixes-v2-0-e8a9a20df636@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMMFHGsC/3WMwQrCMBBEf6Xs2S1JmoTiyf+QHkqS2gXb1KwGp
 eTfjb17GXgzvNmBQ6LAcG52SCETU1wrqFMDbh7XW0DylUEJZaXsBDpHmLYFJ3oHxt5pq6apM0Z
 6qM6WwjFU5TpUnomfMX2O+yx/7b+nLFGgNr4XznprdH+JzO3jNd5dXJa2BgyllC99t1vxsQAAA
 A==
X-Change-ID: 20261130-cci-rpm-fixes-8c462ff3551d
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Wolfram Sang <wsa@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX5lF7nbFGc+LS
 PUONRo97gbiCFx6i6FuLGry2sBrQvrx/a9ZyMYtEptX9MWyJWFQlxkcWJNs9ehGG0E8xmGiI6e+
 JUJQ3OK/a9VcOeG5zKOed4XYdE5s8zzPz1Ojq0kmd6ncCNg0gtreMqvpVO+TC7eullXbdweVQt3
 gB00gGDMki53JRrH/VnJYyFVxYZnnknkdNivjYF7KYsUGApfVAJEVxOF+FRGWCvp01xmpU1Uhfx
 ZLpVZX6Sf8+dzGtailQSBf1IiHaUleYBL+WWJx5p+NA30vzOCFwjyZrQ6AXG7U0rM7RxM1AKHI6
 zdNX8+xtnnflJuGK9A4X3eS62IqESKdlNHn02OtdPzFfDFTJ2cLzDELubo7EUeEv3qqNLa5Oo9X
 X3n9vmZF994YW9hPyC+KwsjYHEa/oj6o7Dwjt52rWjZpiRw7pQqQ6bDTymjHxduKGbsOBBOqDWF
 RyoGwLcDy/uJvtmEZQg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NiBTYWx0ZWRfX0iz73NERxsZn
 nQJ0ci4ynYAomVsZWfHOmOv53Wq+9i95L/cuzxC1W1OM7bx7PXiLhH+mOSHYWsBtyIbczigO8+5
 NaTRM7CttxzJYyKaFBgrpme00nCxllc=
X-Proofpoint-ORIG-GUID: 7I_N6IwTEzcb3GdsmGhFX2sYCc6FF_Cz
X-Proofpoint-GUID: 7I_N6IwTEzcb3GdsmGhFX2sYCc6FF_Cz
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1c05cd cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=whGlhlPgaIFAImetTSYA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110056

Two unrelated runtime PM issues fixes in CCI driver:

The first one makes cci_remove() hold a runtime PM reference across the
master halt sequence. The driver core drops its own reference before
calling remove(), so the halt request was written with the CCI clocks
gated and the completion simply timed out.

The second one drops the now bogus clk disabling on the probe error
path, which since the devm_pm_runtime_set_active_enabled() conversion is
already taken care of by the runtime PM devres cleanup.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v2:
- Patch 2: keep disabling the clocks on the probe error path when
  CONFIG_PM=n, where devm_pm_runtime_set_active_enabled() is a no-op stub
  and runtime PM never releases them (Andi)
- Patch 2: dropped Konrad's Reviewed-by as the hunk changed
- Link to v1: https://lore.kernel.org/r/20261130-cci-rpm-fixes-v1-0-45d80c6d6548@oss.qualcomm.com

---
Loic Poulain (2):
      i2c: qcom-cci: Hold a runtime PM reference while halting in remove()
      i2c: qcom-cci: Do not disable the clocks twice on the probe error path

 drivers/i2c/busses/i2c-qcom-cci.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)
---
base-commit: 52ef84e575b0a2c6a51fd34039518ef0edfe2a54
change-id: 20261130-cci-rpm-fixes-8c462ff3551d

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

