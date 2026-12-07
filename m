Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639619;
	b=AKoIT04EQpOljYcBq2baeBDR+PH1a89xRDR9wKiIa0vft5b8VHIMcCCsCwVg1QQxkKMR
	 OacnyDrN7lHIDDlytPrdNivW2R/QYWUOPTiLm+Iw5GVnW0iMP1M3DsmALJ+2BQdSZEIIe
	 SeYD4INf2+OD2W4hKH2p994pAOAbvkWQCfRDDV3b7sFmLC1Kh5SXsICCBO553NPkOQiO2
	 HUPdaKkFDCN3SN5/nDE07BpVj/mR6spBvBxZ6GzwLD6ot/4+nv3m471H7i3+NqBb+C01+
	 9aBpD5+YZZpCqPQzdUVOzu8iYu81aCgkeClW1cbOJJetvrh7nC83Cp8qCx0Ek8yhf8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=;
	b=bjKUPN5fi9/UxjnizVWpJ6M6L2jtzbwX/RRTgRtnWuePGe0AxU+Sdv7/RfkNPJkWjtys
	 ym4l35O7pd6eRAnV/wUmRnad40aF6tRLjouXqVIATB/9XzvVApGHI3BTzdLb7THhwwY/f
	 Q5hiUoboFtzoZVYSi7PZUMpnTeH+6X8OgqgS0mNP+k+BrutDm4MFpn2PMVucM+UAp8Wf2
	 JnrzKPE+JMbHx/ubYi4dJKXbtBHaAA67EbPUILqE29PbCapLcY+iG1vIurNczwJwffIc3
	 Ng4yGh6GjSlrVQmKCdrBVP87W7e0Afzbwgcm1e8Akb2k3qsEqwTN0g9EO4rlNgNG26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcODif77;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8T3n39M;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35725606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35725606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IcODif77;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F8T3n39M
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQFT73347626
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:33:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=; b=IcODif77UIl8evcP
	4VJLUJ3pADrD21m1hL5SR0hugte3H63OttdMsXes95YgbRbm/HcOsd9LSCJteRzU
	poZkGdAsIA1O2CX110L3WHdBPZcoNEe7TFIrEcQbjSE0B1O3rP1YuH3pUMqIWF9w
	Tf90AlAbHBsh0mvZyzhsroMHW1wIgOYvo15/a/FHcuvq7+U9y251oCwY2JUhxXVq
	nm9m8AP7dMmm4GBePN63xAUJ4ACNNFrDWYrpiChI7dZ5WfXZHCMYVXFjCk/cQdZX
	Vklz4M60lNdji6umgBKnAOERVdK0x3pjZ1muVwPpi6IfMZ9TJ96hHPUiZXSZGtZX
	etnW/w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56x48-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:33:38 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921dfa5b91cso8933216d6.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796639617; x=1797244417; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=;
        b=F8T3n39MbSl9axILISmWNzu7OpuCtdlWQScXT7528TNL/Xg7hzaOQgYdFOmOWOv58Z
         +LrKAHMBB4H8MznwpjmjLNWhFjqzvLp//BYTy7VHaJ0raHqLeuBx8aLxIKnCzmO7+zPX
         9GZjE3ghH1zhfMmFeeOK08DNNVKegcIibkTzOkpqzT8NpmI0oDncbVgOcAltgqb0lnuV
         LIdkB0WK0o6b9wRcJcS65nufkZRpYRzRbTLAg+/39/xvFAaT+rfdTTQEKJyAfxkIyiKD
         X+oAYA0l9WQmr5XWyYcUiaBCGoCFcD1XluKAivAUVIKP8xhZ+r4z2GhtMHCWdmmKL1f6
         gtUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639617; x=1797244417;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BWRAP2UqP273JabUi1BLEU291HmqVMn6CgLZGfnz5N0=;
        b=Uygs3QeMPIVTVde56DPhiLb5ZUgMC5EjkITWo0UbY0/jqTs6/WRawOYuI89tVSzOxd
         j2Y9HFZ5l+tDcwciDKnzUelCq5v+e5ss+Y7PELUvhmZcbggc7RgJriUc4ErDUUTQ5ITQ
         A6vSuOAdrRejT5WfhAFy9byVatCMllokBMkx5F6piQsQp+3/FDscNo8WJjY8lGtd0jP1
         bZJSGxKoPeubOwr6v1MIVuw9e8qXO+1QPX3cY0du3x4ldI2g4BVci3Ht6rhHI8FAAgtB
         7NSrTBUhkJvcb1D8NLPegy6c6UoZ0iGVoZJd2N+VOhg+ByasvHU9KQcsV0S4HhzbxXK1
         dPjA==
X-Gm-Message-State: AB4q+uHNU8a4FCtntTsnDzQa5HXwa+lAX9jeLNSISUSaUG7kwocexdal
	RXB+adOIItf/Kb7B+FSyVpeH8TesFLxkk3Dqo9FEEENMz2H+dPfe+E6cMlrvgvhaoL3xW2ojFpA
	VwghVANtGyuQt5SKmJkPTT/jDTuIMMOMk8UGOKtQ/E6Q3sICO+qJl/Q1g1FW2lgvCZ0GyBpLb7b
	JO
X-Gm-Gg: AZFdTZdtGrY7OX1SQDwVUk2NHvi3c8PlbqdpEwYHFufj1iAwGe4grIMaen2bQmKAdrF
	1xYuWRp5y640PT16iUQBwNtHl3UJqr1MpeKoDIBeYu2R4KiR1NtWhgW+jesVaFxaXvMczx8RCSc
	0RMqF/py+ae93NUZLF18fTxq+3pfI89VnAbvShC+GP4FY5tAIBTZBaPdKrbiode6pdYhWVof/o2
	M3m8Pq5YvNRd801VE/whp0QOsLX0Nv03GUpwt83o4tu0MwaCh9Xcw3zkS/mltztTXQWReKCLmcI
	IofsXRrJLaeZH9cFvNQ4KEoCmpWIE692EbBRFItejDsqLhJA68juiTv9c9dsv8RgAKM3bRrIM1D
	UDoyFAAlFkqsxG44xFcl+7J5EQkO97whY0t9TMYCO9IbdznZrz44BOopB/uT3tSUjyj8nAw==
X-Received: by 2002:ad4:5c83:0:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-921efd19eb4mr158935596d6.2.1796639617170;
        Mon, 07 Dec 2026 02:33:37 -0800 (PST)
X-Received: by 2002:ad4:5c83:0:b0:921:38fb:3be7 with SMTP id 6a1803df08f44-921efd19eb4mr158935336d6.2.1796639616594;
        Mon, 07 Dec 2026 02:33:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b3b724esm410468166b.42.2026.12.07.02.33.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:33:35 -0800 (PST)
Message-ID: <74ceca21-8eab-42b0-b2de-01ed7d6930ca@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:33:33 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: glymur-hp-omnibook-ultra-kg0xxx: Use
 glymur-cob.dtsi
To: Jason Pettit <jason.pettit@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261205-hp-omnibook-cob-v1-1-c0322be03d0c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfX2Ehp548z2g0p
 e4uiiE5dGhgH9IbhaSt+ARnnWLEEIlLVwBG5IlvR2QqaTaBk7XGbpy8Z1iuJMRfqbeBgq1Uaj0A
 8cUL5OIsiVsmsbm2GgnT7cLJq/vZQFk=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b168b82 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=Ejzf7WZTi45c1e0Oy_0A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-GUID: 7keDSoFeScRf9NVWKo8cVqfu5DcEYGKd
X-Proofpoint-ORIG-GUID: 7keDSoFeScRf9NVWKo8cVqfu5DcEYGKd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMSBTYWx0ZWRfXxB1XbNySnEjk
 2RfUJB7G4ayO8+BbZSodE/tPxcMtzVlZpNesCIs0Ob59XC2Det8WamX+dEJMJFsnnWAGjHaXd8g
 eR5MIyKVkWZDkZ9ig1ucLtKvoEibo80JU7lvFQrZyjo6i6RpieRxAVAYNvPYxy1q+YCWXPbr8tv
 5z2H7BSbRfbFnqEoEBukA2IXtikxDX/rYex4NAKthKlNHqNFzDo6C9ml6Km9+NkT8Z7bAEw7ltQ
 x2bkuNcnKcIFbT4ReWQ3SoaLO3V4vRrShkt0XYOAK3gTpWbHppqJPuGFG6PIj5nmRvXxCm/Qd2L
 RWIHYy2opzly5w4ZzqfaxzmNVcT9j41zJO2esx8oosQ83VgOHoKuZF4SXhS4pl89HjCZquwURT6
 VUUG1KPu6LEfwKWrQ4t2FQ9ug+na7DjzycmAR+CKKVmSOXM1kJeMqTNTQue3733dS+Pf9GHpQfB
 xpdsteuDYilgehZLUVw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070031

On 12/5/26 7:59 PM, Jason Pettit wrote:
> The OmniBook Ultra 14-kg0xxx uses the compute-on-board PMIC and
> regulator layout described by glymur-cob.dtsi. Include it instead of
> glymur.dtsi and the individual PMIC dtsi files, and drop the board's
> own copies of the regulators and of the PHY, eUSB2 repeater and TCSR
> supplies it provides. This also replaces the board-local
> vreg_<ldo>_eN_<voltage> labels with the vreg_<ldo><pmic><bus> names
> used by glymur-cob.dtsi and the other Glymur boards.
> 
> This changes the following for this board, taking the values
> glymur-cob.dtsi settled on in commit 6fdce1f4a17b ("arm64: dts: qcom:
> Consolidate Glymur CoB power grid"):
> 
>  - vreg_l3c1 and vreg_l2c1 (pcie3 PHY) move from 936 mV to 952 mV and
>    from 1.2 V to 1.216 V; vreg_l2f0 (USB QMP PHY and TCSR refgen) moves
>    from 936 mV to 944 mV.
>  - vreg_l15b0 becomes always-on and vreg_l4c1 regulator-boot-on.
>  - The remaining CoB rails are registered, though unused by this board.
> 
> Tested on the OmniBook Ultra 14-kg0xxx: NVMe, Wi-Fi, Bluetooth, USB-C,
> display, GPU, audio and cameras work.
> 
> Signed-off-by: Jason Pettit <jason.pettit@oss.qualcomm.com>
> ---

As Sashiko points out, we can now drop the rpmh include

Konrad
