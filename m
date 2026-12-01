Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140080;
	b=la79ReMRNnw0+S2NDEkd0Jc8pHxpB0Qeg0vSJwTMrh7hwWEZk4VQ3iYVH4gMITcdbi0i
	 hF+i1kTe3RHWr+eRNSeV9S76tVcA1csBynOTC2+BeP4YXXXSes7ncmawg6h0YQ+pZ37oe
	 W+abcovO2M7XCIgeU+sqGUmpTV/MFZT8TNfvDsup62olI4EMWkTYvOBJcrcn/KPbssbPW
	 MtxrUpe9VCAnEJPYUeOuc1dV7ZGc1qo/8jgLQkOSpidvMRJaio0913QYuq/K/x6I645f+
	 BLeZ+DnSHMwCZO0lZagDj1P/iiwKoSOGsSV8hFJM6VnRfK1h25qPxlKk88eubOPeJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
	b=fxEecNo+y3MeVsH1m0405l5Y2rDBI67dL4IUQPTz1F5Z/2Ct4l7u+irsL+yTgywtqmsm
	 3YxiweGgd7EGwv0Y3CQyejxGYcGHWBgiD92ro1FZiFssvHCOS5e6NHRlmNxkt9u9C1JIT
	 U2c6waKnreZghr03hVI+f9HaF+vI8O8MuKiU5hglKQR6MdNMc4GdGrsF9Guxlz/iQLzUD
	 UVm66Rn930sq2lVC8CyuXO43FIep1hJJK7E11o9qMIjgBQFkA7GaZKBV+mzUQqWAjeuRj
	 4AnMI8y22uEnpyzlMf4kQY8TCVxJUZByRz+JwLu0t47knMN18rTmLWiKlwBhkrl4shw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Gyve8b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyp07DbE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82A47606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 15:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82A47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K6Gyve8b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iyp07DbE
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6uec2101044
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 15:47:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=27u72wzXye0J6kg0s/fWf8
	s5hLbMsAY83+FoGjN+ues=; b=K6Gyve8b8DIk3H/SVSAAzj6ajxKs9/92TNvX78
	rszyL/PJcte5QotSZyplZuCbok9soIaD8N2FwkgX4MiTXcP9wzoFHPR64SoyjtBT
	7108faOWhvnnKVheV4fMYTufgn0XQzWS0Y/H32NvPet4SnTx7r/nZSFP/OgJoMAM
	qbjZvDAHVS8iVUZNtAhvk7f07z6UPFrWyqp87Q/iTUQTBZzeLYz3WUfoSk2jJ8rA
	BWmiUXkgj4GcyAPEm63G3qQkHctn/Ie0qgvRwALufLhXZJYT209mhk8H1B+cYnRR
	EJztOQG1hT3kFk27yOuxntde15NC4bYU28uXi4/xKOAxSsbw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4tmaj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 15:47:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2c0e6653so1011735085a.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:47:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140077; x=1796744877; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
        b=iyp07DbELxRZquNQzFQr+7bryT5nHjrh9+zQgHU7fm4756gcV7dvMMqKMs+8HyQ1rK
         EL9NRlPVQ7tpWil9dHI3pz5wMwzgrYImW4pQZqRAOO05PI8UB/vpVPgDg5aeWA76RrSY
         5AE0cf2kkGtQ8Qn+a5jd699WIaUPdmkvQsIb1MdhU3AExGB5C6cpr6ZAK8sGxGisVhec
         BIUwW7zh5BGyu2+ZWHsZ2ophQA1gPh7MSsDzHq/sCj1aUpHAJHUY4kD1rSszydnOACMi
         NEPm9eRAYxpZVcy0jqh5+LKRBjnsjuk2aybKIrO3bmTXmZry6uu4JhtV9Jiyrt0pucQL
         hDZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140077; x=1796744877;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=27u72wzXye0J6kg0s/fWf8s5hLbMsAY83+FoGjN+ues=;
        b=QlljrtLOhmV3oU14sOtfW+P8zicioQgKsqBbRuMdBQPnx5uXn1RdiWfLRRvnjxJpwB
         Igm+ufdxbMWw43Z2cWXjhoBLfVCaLH4mwNaYbwwoOC8gqU3qRmjhbSJ7rJlHj3neNEQf
         wA6eyOS1EX23Bz07O4fDoubxonVJsvso/xipDzg6+XYzYJSP+5CdKA24k/r61CBgLsmA
         i79L1kY2Nfa9CWCE6xkS2Icjs08uXHNlzeIrW4H9vF85Tf/Ed4uf4+zuI8yP5w0iDcYU
         oTlW4HJPCsXLq0Gx1ize/rJX23We4GaoXt+v3AonBbE8UZU7NEtQPoAVwQPx8J/dF9aR
         vauw==
X-Gm-Message-State: APuU4Z8D9NCbiwPMOiXoWRxDrOmZ5VtVrl8tBfE92xRC2rjSXP8ROq/o
	Ji8IUMe9+tY6oFr2aVjQa0IQDyOrGMcyYmHCQZPX6OqFxlzWMCu5poFmLuLeFSdPURYcvLRXa1/
	5YJPkqXeEsd/wbVIz0kWhlidSjpR2VkDXzUzJI19maoJ78F/HXtkyvODYr9DI0xZbdoKU
X-Gm-Gg: AZFdTZdV0zGPUrBzGlwsOYQAbNUpnMQ7NX75EwgzmVni+ANJDs+AhZSAURQ5+AttQA+
	kJN+AGtnhNSBxBUXzdBy0GENcrPQTlFkHJZD3M/UBT4vvYcn7/HBoDP+TDBdhdOvijY9Lg1xm4c
	QidKly7vRB/yFmV6K4CSCOz3LnywqDFhKk1FLjYxvSD0xvr4EDCBl28SP3gxjvDxF/c1g44AFiv
	1tG1zmWArTBYRGo981ORia3Myvhlj9EguoPcWvirt2fjqYdSTlgU/hQ0VhOEqocCduJetHcfUxL
	jt6NIHkpxsOXaXEcNWrG3lktHqudMfHJjrF+9jMlQ/LhY8Vq4WZ7K6xNospzdhJ+mkTvuPT0nZi
	cTrcx6F0yn1DGlJzLXSfd2z4IoNVdD4WS3V2DZyV5ZVDGXpxMX3Ee1gCsnOaRuFO+3ndYrWHBUk
	c9n1wwp0iAAY6Xd67n4m9V0Z0XoEYXdqyBQwRSISB3TvG1SisnzaCtrqYRC9UzoVQ=
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839506585a.28.1796140077108;
        Tue, 01 Dec 2026 07:47:57 -0800 (PST)
X-Received: by 2002:a05:620a:a99b:20b0:94a:e52:b566 with SMTP id af79cd13be357-94a0e52b840mr2839500885a.28.1796140076648;
        Tue, 01 Dec 2026 07:47:56 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6baa3882sm70348718f8f.49.2026.12.01.07.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:47:55 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/7] dt-bindings: pinctrl: qcom: fix issues in pins
 patterns
Date: Tue, 01 Dec 2026 16:47:50 +0100
Message-Id: <20261201-pinctrl-qcom-pins-pattern-fixes-v1-0-4cc1a5c7ef72@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACbsDmsC/x3MQQqEMAxA0atI1hOwnSKOV5FZaI0aGGtNigyId
 7e6fHz4BygJk0JTHCC0s/IaMsyrAD93YSLkIRtsaStjS4ORg0/yw82vyw3F2KVEEnDkPyna/v2
 pXO+GsXaQL1HoCXnSfs/zAgxZIFhxAAAA
X-Change-ID: 20261201-pinctrl-qcom-pins-pattern-fixes-2b3964b4df84
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>,
        Sivaprakash Murugesan <sivaprak@codeaurora.org>,
        Selvam Sathappan Periakaruppan <speriaka@codeaurora.org>,
        Rajkumar Ayyasamy <arajkuma@codeaurora.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Martin Botka <martin.botka@somainline.org>,
        Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1555;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=zrzbC1jhNibC0Ui1eLlKvGB2AwoWl0B9URGBJ5osIb8=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrDuwpho1MwAD+n240W27D3NzVFpUw9EYWsBgRZ
 zF8uQg1urSJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaw7sKQAKCRAFnS7L/zaE
 w+oJD/0Tc3JSabs48MYpcZqullqtsXPEmD0RdwNMjEenYMZvhYisHl8iljvrApyRCn0sGoh2e6a
 1NYcB0KidoemztDr/dS2y2Fc9zrzbLLFpIYrniEHRM40ECUlSJ2whG17ns4p72Ys3ONM9jZ9Ypd
 JyZypZ0ApDvcrY3QiaoaKqAb0DiEm07vCSjVPsavfMcfn6KVYR7OoE2zIDC9DsQl1LZW5p+js0F
 2ry3fXWRSooHGwPgHePIlf8ffAoaibPCPZ0abM6WksXmZXEo4P29xlINdVyzV41yJA5+7c10Hc4
 +4Xy+n04UQ5UUB/oHpg1vWkWmRfymPQYfsj6+Ngc8q9dU6ksShiDj844SQtBMCduYbHYbWVzlqo
 7MgrC4KpQ2SBAKmB4xu9rzPcDPThjMGjpUaKOBLJhDaP42+vHEVp0RlxAU6JNs3AKnQOtJXsGw/
 6jRkyuOxghxorrfdAEBCmQCQIrHi1LG50gHU80eCwkPSE6vchal1245gstsNtGbHzXI5Mg5lkwt
 0vrEAoW/EoADXUKb2eiByhxDcgmJot7++WqJ2EoPh6tnjhJKTwjfsY5qME7zQHD7jyCnx/uQtZc
 dCFIcOVwbVPspM3SPWSQgm8Bgog55BSWWr3GpYWYEO1sI/5GOPrFgsJoDMz9fj7PIKFHMpSILfX
 Kvw1VfwvJZ39ydg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXyw4ZWaeYF6df
 adDX1We55wI+wKHHju51qt7z6HH47azdBBa9yo1c+Vkg3WJgpK1gF2aFvOq1f86AkAcJLzHtQHM
 JMcjP692R8I2Iw/RJS6AB2hruQjFjC0jsNX+FPvotN/SDmxU68tKEu+pkZLOZR1rTqLZCExNEM2
 hrjk4le2mM88H2HZqvgEAfTnZAKLGYKVEug/h6tnTMOUahYqJtLtA3HgISXY03S7ORaP1BT6Okn
 gFvqCWLZYz7m+8a4iqHuwb9YKVSKELOAdJgaW6RL4XyO6hgKc/NZPmylsanEMZH6R8Kj0M6mcfc
 NTy0Pa9sdtBPwpjsH93ib54WmjMsTc6KtiXsPpqUQciUWe7GPASNG5ihjknVDPnwwxz/rDB371Z
 5c+7NCYXwDepwArhB/3bvKiI6gFNgHbvhfmsyOZo3k3hl4ee2NgNw4T7seST0/0LbBr538fK0qP
 gAlvzp8ffgoeeuQS1wQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0eec2e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=VmZFZMPQselt3JyViF8A:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX5NPG4BLkpvuv
 WSDT9eDIaXJfwyaUFoCwOhu3g16zMu8QmMeNXigxWKUnQy/vGuF2I9VoRoYYsp8FIQeI31TQXF/
 fIoAeUvLKNAGHEZktTEbvQn/tUtRWNo=
X-Proofpoint-GUID: s5PA4VP5BGHV-czw1y5QUk6QC8tWTd1-
X-Proofpoint-ORIG-GUID: s5PA4VP5BGHV-czw1y5QUk6QC8tWTd1-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010062

Fix several issues in the pins property patterns across DT bindings for
Qualcomm pin controllers.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (7):
      dt-bindings: pinctrl: qcom,milos-tlmm: drop nonexistent gpio167 from pins
      dt-bindings: pinctrl: qcom,ipq8074: drop nonexistent gpio70 from pins
      dt-bindings: pinctrl: qcom,ipq6018: fix the pins pattern range
      dt-bindings: pinctrl: qcom,mdm9607-tlmm: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sm6125-tlmm: add missing parentheses to pins pattern
      dt-bindings: pinctrl: qcom,sm8350-lpass-lpi: fix the pins pattern range
      dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO count

 .../devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml         | 2 +-
 .../devicetree/bindings/pinctrl/qcom,ipq8074-pinctrl.yaml         | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,mdm9607-tlmm.yaml  | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,milos-tlmm.yaml    | 2 +-
 Documentation/devicetree/bindings/pinctrl/qcom,sa8775p-tlmm.yaml  | 8 ++++----
 Documentation/devicetree/bindings/pinctrl/qcom,sm6125-tlmm.yaml   | 2 +-
 .../bindings/pinctrl/qcom,sm8350-lpass-lpi-pinctrl.yaml           | 2 +-
 7 files changed, 10 insertions(+), 10 deletions(-)
---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-pinctrl-qcom-pins-pattern-fixes-2b3964b4df84

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

