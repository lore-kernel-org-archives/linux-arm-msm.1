Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001500;
	b=GNODHJVGsazI5kz4kKQ+u8eO4ZT5ADA9DTF32wtQTDMjcb2TjKPI9Ib1KMmrbqvkD3GN
	 BxDdXZ2tn98oBGZ2DrjCKioyFkwL9MxKB19gI+M/yOPE9jCcLaLUjxJr9TviOTpeP8nSy
	 0RMhM4oZ16hrmTW/B8UusLFwE/AXlY5j/0lhwywiLxHKNnD3DcGzhsG2huouUpQg60lrR
	 dbMHTr5WZYu35UpRiJjshXEzjxi1ca6M0g39ZBlWpAVoa9sE35sl+pw4hBcvm0ZFVDExT
	 9NavNGZiMkMWwk5m/JmHqJpXLegLyNkdb8iLRz7f0b+9dRdF9YJ/dFGTKf9Mpui84gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
	b=3JAXmlHANbpdnqGf25sDTmngqD9GFaqpXFjVhiJfw+cuLYTC8jMDvtBh+zN0KFzl/960
	 3SXKyD09A+U4OrzMbI8Z7O9w/+QZI+M6YPbBM+FPMCwXhrBXaF6LDf9omGA8LEPZF8DDR
	 7ZAWYWT5Pu4SFdbnI4k+BxtxyhTPVE+WdV+y7TNrswReuWpPuzCPjZltSeaK+LCniG1Lt
	 U90Vfh4IUw7cRRch0TqI+pHJ9pEy7V65d7zvLlOrLamsEBs5bJbcyA5nWKbQ+LTXNrlHi
	 aT/T6GrDQGczJfrYquSVHKtZH8TPQD9KVOvxFZDb2COp1OCfTQqriodLT7gr5Xlvveg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbtJaUkA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j59leiWn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A3E606A327
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A3E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EbtJaUkA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j59leiWn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvNZv3192476
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:04:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3NYuCgIfRj1
	k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=; b=EbtJaUkAcjLDiYOqMuZH36t3Xai
	aUz2aeCeCuD3Mh6imYSqga/EHLckYBXMzdYBE3lxMlfVZ930aHoZXbHueKty2hw5
	SzJ/l6LfOwAXw0eTP2PynkYOFVJmdM+1D6pK7kpQ1fd4nvb7+OsHBx96VyKsnAbq
	I2f1zwOwc9qfqQjG633o/MMdp7BTV/9+rd+3UoxnGFglFig5DvO4Gp71rj8Zau/n
	x5mUD4Agt3Ts7Rj9SnHgUSVXQCuLIZAp5h1ptIkO4/1Y4ttDxKq4kZicxhtaSQqX
	w5fd9uWmR3WaxSXW9U8hIOyi+y78fJViicxxhXeiStipwIzpull+qz9eccg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg6fbavtg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 15:04:59 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so728093b3a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 07:04:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797001499; x=1797606299; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
        b=j59leiWnNm3YlSmnae1Rec4by5jzAolWadgGSeOPA0S8jOppQqQho1alf5kupiNls5
         tQc0Ioyc+R5M+1oH5YaUhJ6qq3vlW/7q1p+2SBG7nzPRN0MrbPWW/ghQp05760VLOHZQ
         6SBp3gHDqT2RsPkjatW47nxH2imMjeJCkYZq36Nd+MAmUWMO6c/Ede0Fj1p4uwyHN3Ow
         GS9zl+5VG7nTI2piRLegfQ7lj5/sPwSLKOu51ATVbF2pFc3+k/+Tf9+AdPXaDVx+8SYN
         +N/QlqZTFPSVySDecF/dL2eot8RPX29NxBnRktUExeNe42bqwRbOLJLdjn4yvFpH0JLO
         QNdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001499; x=1797606299;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3NYuCgIfRj1k+PhgdqtNWvP6PQP8J1CG4bB0spKK6OU=;
        b=eI8j6thLWBOmGgc3QMXzDISllLhoTedn7QIc4H62PztzvDZQic4ExiEsCI9+y9CAJ4
         2sNMx51tEfwXL0tWJvPuyfdd4WiVJK5XdZN6m8EtHQPqFjMQttLQeg5xqKWwwFmwbBRz
         OG3aiCjypiFDp/UhyGns7VuPDPWua0MRHg+F6/KW8oAZhsY2mr9/ZYkLfO1GS3KTOR6z
         48EXT0c51Vd+7xH0WUE+a3xdFNRs6BSXLhYrE4lM8xVn6g0BMbx000Xi0IVSQhNYfnwm
         n6G0gbIQUQCHM/KSONVLJAUXG3VB3Y8nr5G5r+aulGatD66/rkak6EAME9n92M06/OlP
         sF+Q==
X-Gm-Message-State: AB4q+uF0olM685V5z8MgdQCKeMxWHIXncKTBi2TdjgE2W+45i0yI4SG+
	F8KGnmNS5k+c/KhgDypUR4BPcqDj7Ecl4HVS8crEX/wZGUjuDJenAzVfReG77805/Alr8Y4tXe8
	xtC4N/2klzxdjLenjOGZ1zVDvfrCbUVEsGt/GQQ0lMfPLXV/BjFMAv7Ad+ecBXxa6v3+v
X-Gm-Gg: AZFdTZec6gE7dD3zT6OWHApUVquaBrscNC2L06X4Krfp1uQGlZh1cQ3dpIRUNVDDa9F
	wwoiZdyHuE4XXBGDVzrNnp0MzAoCg55zf1kpoWxVx2vK5bRUq7Qcsaakds9quEwCLubJuVYbeny
	/BJ64wmi7ZaGTRErlcm7KPmNpII8G1XFb6rTFxFkLl3NWUBgVjDfnVqlpnsgtKLMBr4mCY6foI2
	9ql7pXmcQm+Ox2Vrd+NgaYv9Ecne3tgfy7TzsUYMPfW3BJM13jo8KlkMLtiO7xrjHtOgwHQWMSH
	K7wjpYhpRspFmVVS6SslorYNc1/Y/rrJAkQzHrICWDG5CXwz3OqbLcQmLPGX6Oq9NVbF3r2XmCl
	IiUqN2xtKe8VtgR4oyiXiYZrYw0mcJCF07FMe/+Rs5YYgPkgJ45DWaGYykdfSnphvPVGRfl9KzI
	IOQ1R7goFZ7Y/9A5lAvlKhjb/0c+OzJ8cwtqYfuri/zwBjo5rvJ15Hhvt4
X-Received: by 2002:a05:6a00:2e1c:b0:8e2:37c3:7824 with SMTP id d2e1a72fcca58-8e7c40b8c5dmr3392184b3a.11.1797001498927;
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
X-Received: by 2002:a05:6a00:2e1c:b0:8e2:37c3:7824 with SMTP id d2e1a72fcca58-8e7c40b8c5dmr3392155b3a.11.1797001498398;
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1f78748sm2018105b3a.22.2026.12.11.07.04.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:04:58 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH] scsi: ufs: dt-bindings: Add compatible for Seca UFS Host Controller
Date: Fri, 11 Dec 2026 20:34:52 +0530
Message-ID: <20261211150452.1265289-1-yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com>
References: <61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfXwgZJEYyBGJKv
 tO/xPsejEoN7LD7TXr/sNakSFZZyng+/g0Ixislfg/EREhirji/GGkNAW02BHuBCTmG+gRFi6oP
 2OK3zN4wqNInzUFakhZFoZKXo1PMqtE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OSBTYWx0ZWRfX0Bzp39wNRn2F
 gwxEx6iT54j/tQHnP0JT0IVB0Wif2tFUH6XtgWEgt1eO8NlTcBc5kVMhZ81V2veZg6fNPmMzLJ/
 9PFMT6txHKcTUVu0QyfGJzFokGPDn+FeW/BUt0hsCy/Aa8iD8K0DlAfyN1AArNpB3offv8mDsvZ
 gqWmnq8q7rX4pn7lDDOcqzh4E4mIRd3BIRPHMrEzD/gYw+eVPliQFWXxuGUMGAjEee1FZF8MFbL
 Tiij4Vug8RkyVND9Tb/WDABGh24B5avwfUzyYad2gqDBE3ZCuMnbokXL8isIMz+Y8tseH3cFm2K
 yKR/zeiOHpRVLmSfj4vhApecbFrzO/UxU7GWEEsLdrkkGplDNeLR+EUR3yDGiSi0TJdleaPSVl6
 Ovt/vln80hcrHPDHF3hxos5wlcOQu4Adiz16tha/0nefFnsxYXuzEsNP0kskGdGVplMfPXhy0Vc
 IJ10fY4lR175YqcpoSA==
X-Proofpoint-ORIG-GUID: Ci17YoPheaoZeJqP1UCDoqoH85as8lgI
X-Proofpoint-GUID: Ci17YoPheaoZeJqP1UCDoqoH85as8lgI
X-Authority-Analysis: v=2.4 cv=BvoIUoX5 c=1 sm=1 tr=0 ts=6b1c111b cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=66HUWrymWYHPU2aT5R0A:9 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 adultscore=0
 malwarescore=0 suspectscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110059

Superseded by v4, please drop this one:
https://lore.kernel.org/r/89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com

Yadu
